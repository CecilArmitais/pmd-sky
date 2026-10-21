	.include "asm/macros.inc"
	.include "include/overlay_00_022F75E0.inc"

	.text

	arm_func_start RC4Init_Gsi
RC4Init_Gsi: ; 0x022F75E0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov r4, #0
	movs r8, r1
	mov r7, r2
	mov sb, r0
	mov r5, r4
	cmpne r7, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	strb r4, [sb]
	mov r1, r4
	strb r4, [sb, #1]
_022F760C:
	add r0, sb, r1
	strb r1, [r0, #2]
	add r1, r1, #1
	cmp r1, #0x100
	blt _022F760C
	mov r6, #0
	add sl, sb, #2
_022F7628:
	add r0, sb, r6
	ldrb r2, [r0, #2]
	ldrb r1, [r8, r5]
	add r0, sl, r6
	add r2, r4, r2
	add r1, r2, r1
	and r4, r1, #0xff
	add r1, sl, r4
	bl swap_byte_gsi
	mov r1, r7
	add r0, r5, #1
	bl _s32_div_f
	add r6, r6, #1
	cmp r6, #0x100
	and r5, r1, #0xff
	blt _022F7628
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end RC4Init_Gsi

	arm_func_start RC4Encrypt_Gsi
RC4Encrypt_Gsi: ; 0x022F766C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r6, r3
	mov sb, r0
	mov r8, r1
	mov r7, r2
	mov r5, #0
	cmp r6, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r4, sb, #2
_022F7690:
	ldrb r0, [sb]
	add r1, r0, #1
	and r0, r1, #0xff
	strb r1, [sb]
	add r0, sb, r0
	ldrb r1, [sb, #1]
	ldrb r0, [r0, #2]
	add r0, r1, r0
	strb r0, [sb, #1]
	ldrb r2, [sb]
	and r0, r0, #0xff
	add r1, r4, r0
	add r0, r4, r2
	bl swap_byte_gsi
	ldrb r2, [sb]
	ldrb r1, [sb, #1]
	ldrb r0, [r8, r5]
	add r2, sb, r2
	add r1, sb, r1
	ldrb r2, [r2, #2]
	ldrb r1, [r1, #2]
	add r1, r2, r1
	and r1, r1, #0xff
	add r1, sb, r1
	ldrb r1, [r1, #2]
	eor r0, r0, r1
	strb r0, [r7, r5]
	add r5, r5, #1
	cmp r5, r6
	blt _022F7690
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end RC4Encrypt_Gsi

	arm_func_start Sha1Reset_Gsi
Sha1Reset_Gsi: ; 0x022F770C
	cmp r0, #0
	moveq r0, #1
	bxeq lr
	mov r3, #0
	str r3, [r0, #0x14]
	str r3, [r0, #0x18]
	ldr r1, _022F7760 ; =0x67452301
	strh r3, [r0, #0x1c]
	ldr r2, _022F7764 ; =0xEFCDAB89
	str r1, [r0]
	ldr r1, _022F7768 ; =0x98BADCFE
	str r2, [r0, #4]
	ldr r2, _022F776C ; =0x10325476
	str r1, [r0, #8]
	ldr r1, _022F7770 ; =0xC3D2E1F0
	str r2, [r0, #0xc]
	str r1, [r0, #0x10]
	str r3, [r0, #0x60]
	str r3, [r0, #0x64]
	mov r0, r3
	bx lr
	.align 2, 0
_022F7760: .word 0x67452301
_022F7764: .word 0xEFCDAB89
_022F7768: .word 0x98BADCFE
_022F776C: .word 0x10325476
_022F7770: .word 0xC3D2E1F0
	arm_func_end Sha1Reset_Gsi

	arm_func_start Sha1Result_Gsi
Sha1Result_Gsi: ; 0x022F7774
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	mov r4, r1
	cmpne r4, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r5, #0x64]
	cmp r1, #0
	movne r0, r1
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, [r5, #0x60]
	cmp r1, #0
	bne _022F77D8
	bl Sha1PadMessage
	mov r2, #0
	mov r1, r2
_022F77B4:
	add r0, r5, r2
	add r2, r2, #1
	strb r1, [r0, #0x1e]
	cmp r2, #0x40
	blt _022F77B4
	str r1, [r5, #0x14]
	str r1, [r5, #0x18]
	mov r0, #1
	str r0, [r5, #0x60]
_022F77D8:
	mov r2, #0
_022F77DC:
	bic r1, r2, #3
	and r0, r2, #3
	rsb r0, r0, #3
	ldr r1, [r5, r1]
	mov r0, r0, lsl #3
	mov r0, r1, lsr r0
	strb r0, [r4, r2]
	add r2, r2, #1
	cmp r2, #0x14
	blt _022F77DC
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Sha1Result_Gsi

	arm_func_start Sha1Input_Ghi
Sha1Input_Ghi: ; 0x022F780C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r4, r2
	mov r6, r0
	mov r5, r1
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r6, #0
	cmpne r5, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r6, #0x60]
	cmp r0, #0
	movne r0, #3
	strne r0, [r6, #0x64]
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r6, #0x64]
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r7, #1
	b _022F78B0
_022F785C:
	ldrsh r0, [r6, #0x1c]
	mov r2, r0
	add r0, r0, #1
	strh r0, [r6, #0x1c]
	ldrb r1, [r5]
	add r0, r6, r2
	strb r1, [r0, #0x1e]
	ldr r0, [r6, #0x14]
	adds r0, r0, #8
	str r0, [r6, #0x14]
	bne _022F7898
	ldr r0, [r6, #0x18]
	adds r0, r0, #1
	str r0, [r6, #0x18]
	streq r7, [r6, #0x64]
_022F7898:
	ldrsh r0, [r6, #0x1c]
	cmp r0, #0x40
	bne _022F78AC
	mov r0, r6
	bl Sha1ProcessMessageBlock
_022F78AC:
	add r5, r5, #1
_022F78B0:
	cmp r4, #0
	sub r4, r4, #1
	beq _022F78C8
	ldr r0, [r6, #0x64]
	cmp r0, #0
	beq _022F785C
_022F78C8:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end Sha1Input_Ghi

	arm_func_start Sha1ProcessMessageBlock
Sha1ProcessMessageBlock: ; 0x022F78D0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x150
	ldr r1, _022F7B20 ; =ov00_02318474
	add r5, sp, #0
	mov lr, r0
	ldmia r1, {r0, r1, r2, r3}
	stmia r5, {r0, r1, r2, r3}
	mov r4, #0
	mov r5, r4
	add r2, sp, #0x10
_022F78F8:
	add r3, lr, r5
	ldrb r0, [r3, #0x1e]
	add r5, r5, #4
	mov r1, r0, lsl #0x18
	str r1, [r2, r4, lsl #2]
	ldrb r0, [r3, #0x1f]
	orr r1, r1, r0, lsl #16
	str r1, [r2, r4, lsl #2]
	ldrb r0, [r3, #0x20]
	orr r1, r1, r0, lsl #8
	str r1, [r2, r4, lsl #2]
	ldrb r0, [r3, #0x21]
	orr r0, r1, r0
	str r0, [r2, r4, lsl #2]
	add r4, r4, #1
	cmp r4, #0x10
	blt _022F78F8
	mov r5, #0x10
	add r4, sp, #0x10
_022F7944:
	add r3, r4, r5, lsl #2
	ldr r1, [r3, #-0xc]
	ldr r0, [r3, #-0x20]
	ldr r2, [r3, #-0x38]
	eor r0, r1, r0
	ldr r1, [r3, #-0x40]
	eor r0, r2, r0
	eor r1, r1, r0
	mov r0, r1, lsr #0x1f
	orr r0, r0, r1, lsl #1
	str r0, [r4, r5, lsl #2]
	add r5, r5, #1
	cmp r5, #0x50
	blt _022F7944
	ldmia lr, {r0, r1, r2, r3, ip}
	ldr r8, [sp]
	mov sb, #0
	add r7, sp, #0x10
_022F798C:
	mvn r6, r1
	mov r5, r0, lsr #0x1b
	and r4, r1, r2
	and sl, r6, r3
	ldr r6, [r7, sb, lsl #2]
	add sb, sb, #1
	orr r4, r4, sl
	orr r5, r5, r0, lsl #5
	add r4, r5, r4
	add r4, ip, r4
	mov ip, r3
	add r5, r6, r4
	mov r4, r1, lsr #2
	mov r3, r2
	orr r2, r4, r1, lsl #30
	cmp sb, #0x14
	mov r1, r0
	add r0, r8, r5
	blt _022F798C
	ldr r6, [sp, #4]
	mov r7, #0x14
	add r5, sp, #0x10
_022F79E4:
	mov sb, r0, lsr #0x1b
	eor r8, r1, r2
	ldr r4, [r5, r7, lsl #2]
	orr sb, sb, r0, lsl #5
	eor r8, r3, r8
	add r8, sb, r8
	add r8, ip, r8
	add r7, r7, #1
	mov ip, r3
	add r8, r4, r8
	mov r4, r1, lsr #2
	mov r3, r2
	orr r2, r4, r1, lsl #30
	cmp r7, #0x28
	mov r1, r0
	add r0, r6, r8
	blt _022F79E4
	ldr r8, [sp, #8]
	mov sb, #0x28
	add r7, sp, #0x10
_022F7A34:
	orr r6, r2, r3
	mov r5, r0, lsr #0x1b
	and r4, r2, r3
	and sl, r1, r6
	ldr r6, [r7, sb, lsl #2]
	add sb, sb, #1
	orr r4, r4, sl
	orr r5, r5, r0, lsl #5
	add r4, r5, r4
	add r4, ip, r4
	mov ip, r3
	add r5, r6, r4
	mov r4, r1, lsr #2
	mov r3, r2
	orr r2, r4, r1, lsl #30
	cmp sb, #0x3c
	mov r1, r0
	add r0, r8, r5
	blt _022F7A34
	ldr r6, [sp, #0xc]
	mov r7, #0x3c
	add r5, sp, #0x10
_022F7A8C:
	mov sb, r0, lsr #0x1b
	eor r8, r1, r2
	ldr r4, [r5, r7, lsl #2]
	orr sb, sb, r0, lsl #5
	eor r8, r3, r8
	add r8, sb, r8
	add r8, ip, r8
	add r4, r4, r8
	add r7, r7, #1
	mov ip, r3
	add r8, r6, r4
	mov r4, r1, lsr #2
	mov r3, r2
	orr r2, r4, r1, lsl #30
	cmp r7, #0x50
	mov r1, r0
	mov r0, r8
	blt _022F7A8C
	ldr r4, [lr]
	mov r0, #0
	add r4, r4, r8
	str r4, [lr]
	ldr r4, [lr, #4]
	add r1, r4, r1
	str r1, [lr, #4]
	ldr r1, [lr, #8]
	add r1, r1, r2
	str r1, [lr, #8]
	ldr r1, [lr, #0xc]
	add r1, r1, r3
	str r1, [lr, #0xc]
	ldr r1, [lr, #0x10]
	add r1, r1, ip
	str r1, [lr, #0x10]
	strh r0, [lr, #0x1c]
	add sp, sp, #0x150
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F7B20: .word ov00_02318474
	arm_func_end Sha1ProcessMessageBlock

	arm_func_start Sha1PadMessage
Sha1PadMessage: ; 0x022F7B24
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldrsh r1, [r4, #0x1c]
	add r0, r1, #1
	cmp r1, #0x37
	strh r0, [r4, #0x1c]
	ble _022F7BB8
	add r0, r4, r1
	mov r1, #0x80
	strb r1, [r0, #0x1e]
	ldrsh r0, [r4, #0x1c]
	cmp r0, #0x40
	bge _022F7B7C
	mov r1, #0
_022F7B5C:
	ldrsh r2, [r4, #0x1c]
	add r0, r4, r0
	add r2, r2, #1
	strh r2, [r4, #0x1c]
	strb r1, [r0, #0x1e]
	ldrsh r0, [r4, #0x1c]
	cmp r0, #0x40
	blt _022F7B5C
_022F7B7C:
	mov r0, r4
	bl Sha1ProcessMessageBlock
	ldrsh r0, [r4, #0x1c]
	cmp r0, #0x38
	bge _022F7BF4
	mov r1, #0
_022F7B94:
	ldrsh r2, [r4, #0x1c]
	add r0, r4, r0
	add r2, r2, #1
	strh r2, [r4, #0x1c]
	strb r1, [r0, #0x1e]
	ldrsh r0, [r4, #0x1c]
	cmp r0, #0x38
	blt _022F7B94
	b _022F7BF4
_022F7BB8:
	add r0, r4, r1
	mov r1, #0x80
	strb r1, [r0, #0x1e]
	ldrsh r0, [r4, #0x1c]
	cmp r0, #0x38
	bge _022F7BF4
	mov r1, #0
_022F7BD4:
	ldrsh r2, [r4, #0x1c]
	add r0, r4, r0
	add r2, r2, #1
	strh r2, [r4, #0x1c]
	strb r1, [r0, #0x1e]
	ldrsh r0, [r4, #0x1c]
	cmp r0, #0x38
	blt _022F7BD4
_022F7BF4:
	ldr r1, [r4, #0x18]
	mov r0, r4
	mov r1, r1, lsr #0x18
	strb r1, [r4, #0x56]
	ldr r1, [r4, #0x18]
	mov r1, r1, lsr #0x10
	strb r1, [r4, #0x57]
	ldr r1, [r4, #0x18]
	mov r1, r1, lsr #8
	strb r1, [r4, #0x58]
	ldr r1, [r4, #0x18]
	strb r1, [r4, #0x59]
	ldr r1, [r4, #0x14]
	mov r1, r1, lsr #0x18
	strb r1, [r4, #0x5a]
	ldr r1, [r4, #0x14]
	mov r1, r1, lsr #0x10
	strb r1, [r4, #0x5b]
	ldr r1, [r4, #0x14]
	mov r1, r1, lsr #8
	strb r1, [r4, #0x5c]
	ldr r1, [r4, #0x14]
	strb r1, [r4, #0x5d]
	bl Sha1ProcessMessageBlock
	ldmia sp!, {r4, pc}
	arm_func_end Sha1PadMessage

	arm_func_start GsUdpEngineGetEngine
GsUdpEngineGetEngine: ; 0x022F7C58
	ldr r0, _022F7C60 ; =ov00_0232896C
	bx lr
	.align 2, 0
_022F7C60: .word ov00_0232896C
	arm_func_end GsUdpEngineGetEngine

	arm_func_start GsUdpMsgHandlerFree
GsUdpMsgHandlerFree: ; 0x022F7C64
	ldr ip, _022F7C70 ; =ArrayFree_Gsi
	ldr r0, [r0, #0x20]
	bx ip
	.align 2, 0
_022F7C70: .word ArrayFree_Gsi
	arm_func_end GsUdpMsgHandlerFree

	arm_func_start GsUdpMsgHandlerCompare
GsUdpMsgHandlerCompare: ; 0x022F7C74
	ldr ip, _022F7C80 ; =memcmp
	mov r2, #0x10
	bx ip
	.align 2, 0
_022F7C80: .word memcmp
	arm_func_end GsUdpMsgHandlerCompare

	arm_func_start GsUdpMsgHandlerCompare2
GsUdpMsgHandlerCompare2: ; 0x022F7C84
	ldr ip, _022F7C98 ; =memcmp
	add r0, r0, #0x10
	add r1, r1, #0x10
	mov r2, #0x10
	bx ip
	.align 2, 0
_022F7C98: .word memcmp
	arm_func_end GsUdpMsgHandlerCompare2

	arm_func_start GsUdpRemotePeerCompare
GsUdpRemotePeerCompare: ; 0x022F7C9C
	ldr r3, [r0]
	ldr r2, [r1]
	cmp r3, r2
	movne r0, #1
	bxne lr
	ldrh r2, [r0, #4]
	ldrh r0, [r1, #4]
	cmp r2, r0
	movne r0, #1
	moveq r0, #0
	bx lr
	arm_func_end GsUdpRemotePeerCompare

	arm_func_start GsUdpRemotePeerCompare2
GsUdpRemotePeerCompare2: ; 0x022F7CC8
	ldr r2, [r0, #8]
	ldr r0, [r1, #8]
	cmp r2, r0
	movne r0, #1
	moveq r0, #0
	bx lr
	arm_func_end GsUdpRemotePeerCompare2

	arm_func_start GsUdpSocketError
GsUdpSocketError: ; 0x022F7CE0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	bl GsUdpEngineGetEngine
	mov r7, r0
	ldr r2, [r7, #0x24]
	cmp r2, #0
	beq _022F7D04
	ldr r1, [r7, #0x2c]
	mov r0, #3
	blx r2
_022F7D04:
	ldr r0, [r7, #8]
	bl ArrayLength
	mov r6, r0
	mov r5, #0
	cmp r6, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, pc}
	mov r4, #3
_022F7D20:
	ldr r0, [r7, #8]
	mov r1, r5
	bl ArrayNth_Gsi
	ldr r2, [r0, #0x34]
	cmp r2, #0
	beq _022F7D44
	ldr r1, [r0, #0x38]
	mov r0, r4
	blx r2
_022F7D44:
	add r5, r5, #1
	cmp r5, r6
	blt _022F7D20
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GsUdpSocketError

	arm_func_start GsUdpClosedRoutingCB
GsUdpClosedRoutingCB: ; 0x022F7D54
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x10
	mov r8, r1
	mov sb, r0
	bl GsUdpEngineGetEngine
	sub r1, r8, #2
	cmp r1, #1
	mov r5, r0
	movls r8, #2
	bls _022F7D84
	cmp r8, #4
	moveq r8, #3
_022F7D84:
	ldr r0, [r5, #8]
	bl ArrayLength
	mov r7, r0
	cmp r7, #0
	mov r6, #0
	ble _022F7DF0
_022F7D9C:
	ldr r0, [r5, #8]
	mov r1, r6
	bl ArrayNth_Gsi
	mov r4, r0
	ldr r0, [r4, #0x24]
	cmp r0, #0
	beq _022F7DE4
	mov r0, sb
	bl gt2GetRemoteIP
	mov sl, r0
	mov r0, sb
	bl gt2GetRemotePort
	mov r1, r0
	mov r0, sl
	mov r2, r8
	ldr r3, [r4, #0x38]
	ldr r4, [r4, #0x24]
	blx r4
_022F7DE4:
	add r6, r6, #1
	cmp r6, r7
	blt _022F7D9C
_022F7DF0:
	ldr r0, [r5, #0x14]
	cmp r0, #0
	beq _022F7E28
	mov r0, sb
	bl gt2GetRemoteIP
	mov r4, r0
	mov r0, sb
	bl gt2GetRemotePort
	mov r1, r0
	ldr r3, [r5, #0x2c]
	mov r0, r4
	mov r2, r8
	ldr r4, [r5, #0x14]
	blx r4
_022F7E28:
	str sb, [sp, #0xc]
	mov r3, #0
	str r3, [sp]
	ldr r0, [r5, #4]
	ldr r2, _022F7E68 ; =GsUdpRemotePeerCompare2
	add r1, sp, #4
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	addeq sp, sp, #0x10
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, [r5, #4]
	bl ArrayDeleteAt_Gsi
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F7E68: .word GsUdpRemotePeerCompare2
	arm_func_end GsUdpClosedRoutingCB

	arm_func_start GsUdpConnectedRoutingCB
GsUdpConnectedRoutingCB: ; 0x022F7E6C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x20
	mov r4, r1
	mov r5, r0
	bl GsUdpEngineGetEngine
	mov r7, r0
	cmp r4, #7
	addls pc, pc, r4, lsl #2
	b _022F7EE0
_022F7E90: ; jump table
	b _022F7ED4 ; case 0
	b _022F7EE0 ; case 1
	b _022F7EBC ; case 2
	b _022F7EE0 ; case 3
	b _022F7EE0 ; case 4
	b _022F7EE0 ; case 5
	b _022F7EC8 ; case 6
	b _022F7EB0 ; case 7
_022F7EB0:
	mov r0, #7
	str r0, [sp, #4]
	b _022F7EE8
_022F7EBC:
	mov r0, #2
	str r0, [sp, #4]
	b _022F7EE8
_022F7EC8:
	mov r0, #6
	str r0, [sp, #4]
	b _022F7EE8
_022F7ED4:
	mov r0, #0
	str r0, [sp, #4]
	b _022F7EE8
_022F7EE0:
	mov r0, #0xd
	str r0, [sp, #4]
_022F7EE8:
	cmp r4, #2
	bne _022F7F38
	mov r0, r5
	bl gt2GetRemoteIP
	str r0, [sp, #0x14]
	mov r0, r5
	bl gt2GetRemotePort
	strh r0, [sp, #0x18]
	mov r3, #0
	str r3, [sp]
	ldr r0, [r7, #4]
	ldr r2, _022F8080 ; =GsUdpRemotePeerCompare
	add r1, sp, #0x14
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _022F7F38
	ldr r0, [r7, #4]
	bl ArrayDeleteAt_Gsi
_022F7F38:
	ldr r0, [r7, #8]
	bl ArrayLength
	mov sb, r0
	cmp sb, #0
	mov r8, #0
	ble _022F8010
	mvn r6, #0
_022F7F54:
	ldr r0, [r7, #8]
	mov r1, r8
	bl ArrayNth_Gsi
	mov sl, r0
	mov r0, r5
	bl gt2GetRemoteIP
	str r0, [sp, #8]
	mov r0, r5
	bl gt2GetRemotePort
	strh r0, [sp, #0xc]
	mov r0, #0
	str r0, [sp]
	ldr r0, [sl, #0x20]
	ldr r2, _022F8080 ; =GsUdpRemotePeerCompare
	add r1, sp, #8
	mov r3, #0
	bl ArraySearch
	mov fp, r0
	cmp fp, r6
	beq _022F8004
	ldr r0, [sl, #0x2c]
	cmp r0, #0
	beq _022F7FF0
	cmp r4, #2
	moveq r6, #1
	mov r0, r5
	movne r6, #0
	bl gt2GetRemoteIP
	mov r4, r0
	mov r0, r5
	bl gt2GetRemotePort
	ldr r1, [sl, #0x38]
	ldr r2, [sp, #4]
	str r1, [sp]
	mov r1, r0
	mov r0, r4
	ldr r4, [sl, #0x2c]
	mov r3, r6
	blx r4
_022F7FF0:
	ldr r0, [sl, #0x20]
	mov r1, fp
	bl ArrayDeleteAt_Gsi
	add sp, sp, #0x20
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022F8004:
	add r8, r8, #1
	cmp r8, sb
	blt _022F7F54
_022F8010:
	ldr r0, [r7, #0x30]
	cmp r0, #0
	addle sp, sp, #0x20
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r7, #0x10]
	cmp r0, #0
	beq _022F806C
	cmp r4, #2
	moveq r8, #1
	mov r0, r5
	movne r8, #0
	bl gt2GetRemoteIP
	mov r6, r0
	mov r0, r5
	bl gt2GetRemotePort
	ldr r2, [r7, #0x2c]
	mov r1, r0
	str r2, [sp]
	ldr r4, [r7, #0x10]
	ldr r2, [sp, #4]
	mov r0, r6
	mov r3, r8
	blx r4
_022F806C:
	ldr r0, [r7, #0x30]
	sub r0, r0, #1
	str r0, [r7, #0x30]
	add sp, sp, #0x20
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022F8080: .word GsUdpRemotePeerCompare
	arm_func_end GsUdpConnectedRoutingCB

	arm_func_start GsUdpPingRoutingCB
GsUdpPingRoutingCB: ; 0x022F8084
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r5, r0
	mov r4, r1
	bl GsUdpEngineGetEngine
	mov r8, r0
	ldr r0, [r8, #8]
	bl ArrayLength
	mov sb, r0
	cmp sb, #0
	mov r6, #0
	ble _022F8108
_022F80B0:
	ldr r0, [r8, #8]
	mov r1, r6
	bl ArrayNth_Gsi
	mov r7, r0
	ldr r0, [r7, #0x30]
	cmp r0, #0
	beq _022F80FC
	mov r0, r5
	bl gt2GetRemoteIP
	mov r6, r0
	mov r0, r5
	bl gt2GetRemotePort
	mov r1, r0
	ldr r3, [r7, #0x38]
	ldr r5, [r7, #0x30]
	mov r0, r6
	mov r2, r4
	blx r5
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F80FC:
	add r6, r6, #1
	cmp r6, sb
	blt _022F80B0
_022F8108:
	ldr r0, [r8, #0x18]
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	mov r0, r5
	bl gt2GetRemoteIP
	mov r6, r0
	mov r0, r5
	bl gt2GetRemotePort
	mov r1, r0
	ldr r3, [r8, #0x2c]
	ldr r5, [r8, #0x18]
	mov r0, r6
	mov r2, r4
	blx r5
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end GsUdpPingRoutingCB

	arm_func_start GsUdpReceivedRoutingCB
GsUdpReceivedRoutingCB: ; 0x022F8144
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x44
	mov r5, r2
	mov r7, r0
	mov r6, r1
	mov r4, r3
	bl GsUdpEngineGetEngine
	mov sl, r0
	cmp r5, #0x10
	blt _022F8218
	add r8, sp, #0x18
	mov r3, r6
	mov r2, #8
_022F8178:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [r8]
	strb r0, [r8, #1]
	add r8, r8, #2
	bne _022F8178
	mov r3, #0
	str r3, [sp]
	ldr r0, [sl, #8]
	ldr r2, _022F8268 ; =GsUdpMsgHandlerCompare2
	add r1, sp, #8
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _022F8218
	ldr r0, [sl, #8]
	bl ArrayNth_Gsi
	mov sb, r0
	ldr r0, [sb, #0x28]
	cmp r0, #0
	beq _022F8218
	mov r0, r7
	bl gt2GetRemoteIP
	mov r8, r0
	mov r0, r7
	bl gt2GetRemotePort
	str r4, [sp]
	ldr r2, [sb, #0x38]
	mov r1, r0
	str r2, [sp, #4]
	ldr r4, [sb, #0x28]
	mov r0, r8
	add r2, r6, #0x10
	sub r3, r5, #0x10
	blx r4
	add sp, sp, #0x44
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F8218:
	ldr r0, [sl, #0x1c]
	cmp r0, #0
	addeq sp, sp, #0x44
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	mov r0, r7
	bl gt2GetRemoteIP
	mov r8, r0
	mov r0, r7
	bl gt2GetRemotePort
	str r4, [sp]
	ldr r2, [sl, #0x2c]
	mov r1, r0
	str r2, [sp, #4]
	ldr r4, [sl, #0x1c]
	mov r0, r8
	mov r2, r6
	mov r3, r5
	blx r4
	add sp, sp, #0x44
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F8268: .word GsUdpMsgHandlerCompare2
	arm_func_end GsUdpReceivedRoutingCB

	arm_func_start GsUdpUnrecognizedMsgCB
GsUdpUnrecognizedMsgCB: ; 0x022F826C
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r6, r1
	mov r5, r2
	mov r4, r3
	bl GsUdpEngineGetEngine
	ldr lr, [r0, #0x28]
	cmp lr, #0
	beq _022F82C0
	ldr ip, [r0, #0x2c]
	ldr r3, [sp, #0x18]
	mov r0, r6
	mov r1, r5
	mov r2, r4
	str ip, [sp]
	blx lr
	cmp r0, #0
	movne r0, #1
	add sp, sp, #4
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, r6, pc}
_022F82C0:
	mov r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end GsUdpUnrecognizedMsgCB

	arm_func_start GsUdpConnAttemptCB
GsUdpConnAttemptCB: ; 0x022F82CC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x60
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl GsUdpEngineGetEngine
	ldr r1, [sp, #0x80]
	mov r4, r0
	cmp r1, #0x10
	blt _022F8390
	ldr r3, [sp, #0x7c]
	add ip, sp, #0x24
	mov r2, #8
_022F8300:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	bne _022F8300
	str r6, [sp, #0x18]
	strh r5, [sp, #0x1c]
	str r7, [sp, #0x20]
	ldr r0, [r4, #4]
	add r1, sp, #0x18
	bl ArrayAppend_Gsi
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #8]
	ldr r2, _022F83F8 ; =GsUdpMsgHandlerCompare
	add r1, sp, #0x24
	bl ArraySearch
	mvn r1, #0
	cmp r0, r1
	beq _022F8390
	ldr r5, _022F83FC ; =GsUdpClosedRoutingCB
	ldr r4, _022F8400 ; =GsUdpConnectedRoutingCB
	ldr r3, _022F8404 ; =GsUdpPingRoutingCB
	ldr r2, _022F8408 ; =GsUdpReceivedRoutingCB
	ldr r0, [sp, #0x20]
	add r1, sp, #8
	str r5, [sp, #0x10]
	str r4, [sp, #8]
	str r3, [sp, #0x14]
	str r2, [sp, #0xc]
	bl gt2Accept
	add sp, sp, #0x60
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F8390:
	ldr ip, [r4, #0x20]
	cmp ip, #0
	beq _022F83C8
	ldr r0, [sp, #0x80]
	ldr r2, [sp, #0x78]
	str r0, [sp]
	ldr r4, [r4, #0x2c]
	ldr r3, [sp, #0x7c]
	mov r0, r6
	mov r1, r5
	str r4, [sp, #4]
	blx ip
	add sp, sp, #0x60
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F83C8:
	mov r1, #0
	mov r0, r7
	mov r2, r1
	bl gt2Reject
	ldr r0, [r4, #4]
	bl ArrayLength
	mov r1, r0
	ldr r0, [r4, #4]
	sub r1, r1, #1
	bl ArrayRemoveAt_Gsi
	add sp, sp, #0x60
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022F83F8: .word GsUdpMsgHandlerCompare
_022F83FC: .word GsUdpClosedRoutingCB
_022F8400: .word GsUdpConnectedRoutingCB
_022F8404: .word GsUdpPingRoutingCB
_022F8408: .word GsUdpReceivedRoutingCB
	arm_func_end GsUdpConnAttemptCB

	arm_func_start GsUdpEngineIsInitialized
GsUdpEngineIsInitialized: ; 0x022F840C
	stmdb sp!, {r3, lr}
	bl GsUdpEngineGetEngine
	ldr r0, [r0, #0xc]
	ldmia sp!, {r3, pc}
	arm_func_end GsUdpEngineIsInitialized

	arm_func_start GsUdpEngineInitialize
GsUdpEngineInitialize: ; 0x022F841C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x1c
	mov r6, r1
	mov r7, r0
	mov r5, r2
	mov r8, r3
	bl GsUdpEngineGetEngine
	mov r4, r0
	cmp r6, #0
	ldreq r6, _022F8560 ; =0x000005DC
	cmp r5, #0
	ldr r0, [sp, #0x48]
	str r8, [r4, #0x24]
	str r0, [r4, #0x28]
	ldr r1, [sp, #0x38]
	ldr r0, [sp, #0x3c]
	str r1, [r4, #0x10]
	str r0, [r4, #0x14]
	ldr r1, [sp, #0x40]
	ldr r0, [sp, #0x44]
	str r1, [r4, #0x18]
	str r0, [r4, #0x1c]
	ldr r3, [sp, #0x4c]
	ldreq r5, _022F8564 ; =0x000005B4
	add r2, sp, #4
	mov r1, r7
	mov r0, #0
	str r3, [r4, #0x20]
	bl Gt2AddressToString
	ldr r7, _022F8568 ; =GsUdpSocketError
	add r1, sp, #4
	mov r0, r4
	mov r2, r5
	mov r3, r6
	str r7, [sp]
	bl Gt2CreateSocket
	cmp r0, #0
	addne sp, sp, #0x1c
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov r0, #0xc
	mov r1, #1
	mov r2, #0
	bl ArrayNew_Gsi
	cmp r0, #0
	str r0, [r4, #4]
	addeq sp, sp, #0x1c
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r2, _022F856C ; =GsUdpMsgHandlerFree
	mov r0, #0x3c
	mov r1, #1
	bl ArrayNew_Gsi
	cmp r0, #0
	str r0, [r4, #8]
	addeq sp, sp, #0x1c
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r0, [r4]
	ldr r1, _022F8570 ; =GsUdpUnrecognizedMsgCB
	bl gt2SetUnrecognizedMessageCallback
	ldr r0, [r4]
	ldr r1, _022F8574 ; =GsUdpConnAttemptCB
	bl gt2Listen
	ldr r0, [r4]
	bl gt2GetLocalIP
	str r0, [r4, #0x34]
	ldr r0, [r4]
	bl gt2GetLocalPort
	strh r0, [r4, #0x38]
	mov r2, #0
	ldr r1, [sp, #0x50]
	str r2, [r4, #0x30]
	mov r0, #1
	str r0, [r4, #0xc]
	cmp r1, #0
	strne r1, [r4, #0x2c]
	streq r2, [r4, #0x2c]
	mov r0, #0
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022F8560: .word 0x000005DC
_022F8564: .word 0x000005B4
_022F8568: .word GsUdpSocketError
_022F856C: .word GsUdpMsgHandlerFree
_022F8570: .word GsUdpUnrecognizedMsgCB
_022F8574: .word GsUdpConnAttemptCB
	arm_func_end GsUdpEngineInitialize

	arm_func_start GsUdpEngineGetPeerState
GsUdpEngineGetPeerState: ; 0x022F8578
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r7, r0
	mov r6, r1
	mov r5, r2
	bl GsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	bne _022F85B4
	mov r0, #3
	str r0, [r5]
	add sp, sp, #0x10
	mov r0, #0xb
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F85B4:
	str r7, [sp, #4]
	strh r6, [sp, #8]
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #4]
	ldr r2, _022F8618 ; =GsUdpRemotePeerCompare
	add r1, sp, #4
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	bne _022F85F8
	mov r0, #3
	str r0, [r5]
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F85F8:
	ldr r0, [r4, #4]
	bl ArrayNth_Gsi
	ldr r0, [r0, #8]
	bl gt2GetConnectionState
	str r0, [r5]
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022F8618: .word GsUdpRemotePeerCompare
	arm_func_end GsUdpEngineGetPeerState

	arm_func_start GsUdpEngineStartTalkingToPeer
GsUdpEngineStartTalkingToPeer: ; 0x022F861C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x84
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl GsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	addeq sp, sp, #0x84
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	cmp r8, #0
	cmpne r7, #0
	addeq sp, sp, #0x84
	moveq r0, #0xa
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	str r8, [sp, #0x60]
	strh r7, [sp, #0x64]
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #4]
	ldr r2, _022F8830 ; =GsUdpRemotePeerCompare
	add r1, sp, #0x60
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _022F8728
	ldr r0, [r4, #4]
	bl ArrayNth_Gsi
	mov r5, r0
	ldr r0, [r5, #8]
	bl gt2GetConnectionState
	cmp r0, #1
	addeq sp, sp, #0x84
	moveq r0, #5
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	cmp r0, #0
	bne _022F8824
	add r3, sp, #0x24
	mov r2, #8
_022F86C8:
	ldrb r1, [r6]
	ldrb r0, [r6, #1]
	add r6, r6, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F86C8
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #8]
	ldr r2, _022F8834 ; =GsUdpMsgHandlerCompare
	add r1, sp, #0x24
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _022F8824
	ldr r0, [r4, #8]
	bl ArrayNth_Gsi
	ldr r0, [r0, #0x20]
	mov r1, r5
	bl ArrayAppend_Gsi
	b _022F8824
_022F8728:
	add r2, sp, #0x6c
	mov r0, r8
	mov r1, r7
	bl Gt2AddressToString
	ldr r3, _022F8838 ; =GsUdpClosedRoutingCB
	ldr r2, _022F883C ; =GsUdpConnectedRoutingCB
	ldr r1, _022F8840 ; =GsUdpPingRoutingCB
	ldr r0, _022F8844 ; =GsUdpReceivedRoutingCB
	str r3, [sp, #0x1c]
	str r2, [sp, #0x14]
	str r1, [sp, #0x20]
	str r0, [sp, #0x18]
	mov r0, #0x10
	str r0, [sp]
	add r0, sp, #0x14
	str r5, [sp, #4]
	str r0, [sp, #8]
	mov r0, #0
	str r0, [sp, #0xc]
	ldr r0, [r4]
	add r1, sp, #0x68
	add r2, sp, #0x6c
	mov r3, r6
	bl gt2Connect
	ldr r0, [r4, #4]
	add r1, sp, #0x60
	bl ArrayAppend_Gsi
	add r3, sp, #0x24
	mov r2, #8
_022F879C:
	ldrb r1, [r6]
	ldrb r0, [r6, #1]
	add r6, r6, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F879C
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #8]
	ldr r2, _022F8834 ; =GsUdpMsgHandlerCompare
	add r1, sp, #0x24
	bl ArraySearch
	mov r5, r0
	mvn r0, #0
	cmp r5, r0
	ldreq r0, [r4, #0x30]
	addeq r0, r0, #1
	streq r0, [r4, #0x30]
	beq _022F8824
	ldr r0, [r4, #4]
	bl ArrayLength
	mov r1, r0
	ldr r0, [r4, #4]
	sub r1, r1, #1
	bl ArrayNth_Gsi
	str r0, [sp, #0x10]
	ldr r0, [r4, #8]
	mov r1, r5
	bl ArrayNth_Gsi
	ldr r0, [r0, #0x20]
	add r1, sp, #0x10
	bl ArrayAppend_Gsi
_022F8824:
	mov r0, #0
	add sp, sp, #0x84
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022F8830: .word GsUdpRemotePeerCompare
_022F8834: .word GsUdpMsgHandlerCompare
_022F8838: .word GsUdpClosedRoutingCB
_022F883C: .word GsUdpConnectedRoutingCB
_022F8840: .word GsUdpPingRoutingCB
_022F8844: .word GsUdpReceivedRoutingCB
	arm_func_end GsUdpEngineStartTalkingToPeer

	arm_func_start GsUdpEngineSendMessage
GsUdpEngineSendMessage: ; 0x022F8848
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x28
	mov sb, r0
	mov r5, r1
	mov r8, r2
	mov r7, r3
	bl GsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	addeq sp, sp, #0x28
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldrsb r0, [r8]
	mov r3, #0
	ldr r2, _022F8984 ; =GsUdpRemotePeerCompare
	cmp r0, #0
	ldrne r0, [sp, #0x48]
	str sb, [sp, #0x1c]
	strh r5, [sp, #0x20]
	addne r6, r0, #0x10
	str r3, [sp]
	ldr r0, [r4, #4]
	add r1, sp, #0x1c
	ldreq r6, [sp, #0x48]
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	bne _022F88DC
	add r2, sp, #4
	mov r0, sb
	mov r1, r5
	bl Gt2AddressToString
	add sp, sp, #0x28
	mov r0, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F88DC:
	ldr r0, [r4, #4]
	bl ArrayNth_Gsi
	mov r4, r0
	ldr r0, [r4, #8]
	bl gt2GetOutgoingBufferSize
	cmp r6, r0
	ble _022F890C
	ldr r0, [sp, #0x4c]
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0xc
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F890C:
	mov r0, r6
	bl gsimalloc
	mov r5, r0
	mov r3, r5
	mov r2, #8
_022F8920:
	ldrb r1, [r8]
	ldrb r0, [r8, #1]
	add r8, r8, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F8920
	ldr r2, [sp, #0x48]
	mov r1, r7
	add r0, r5, #0x10
	bl memcpy
	ldr r0, [r4, #8]
	ldr r3, [sp, #0x4c]
	mov r1, r5
	mov r2, r6
	bl Gt2Send
	mov r4, r0
	mov r0, r5
	bl gsifree
	cmp r4, #0
	movne r0, #8
	moveq r0, #0
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022F8984: .word GsUdpRemotePeerCompare
	arm_func_end GsUdpEngineSendMessage

	arm_func_start GsUdpEngineThink
GsUdpEngineThink: ; 0x022F8988
	stmdb sp!, {r3, lr}
	bl GsUdpEngineGetEngine
	ldr r1, [r0, #0xc]
	cmp r1, #0
	moveq r0, #3
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0]
	bl gt2Think
	mov r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end GsUdpEngineThink

	arm_func_start GsUdpEngineShutdown
GsUdpEngineShutdown: ; 0x022F89B0
	stmdb sp!, {r4, lr}
	bl GsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	moveq r0, #3
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4]
	bl gt2CloseSocket
	ldr r0, [r4, #8]
	bl ArrayFree_Gsi
	ldr r0, [r4, #4]
	bl ArrayFree_Gsi
	mov r0, #0
	str r0, [r4, #0xc]
	ldmia sp!, {r4, pc}
	arm_func_end GsUdpEngineShutdown

	arm_func_start GsUdpEngineGetLocalPort
GsUdpEngineGetLocalPort: ; 0x022F89F0
	stmdb sp!, {r3, lr}
	bl GsUdpEngineGetEngine
	ldr r1, [r0, #0xc]
	cmp r1, #0
	ldrneh r0, [r0, #0x38]
	moveq r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end GsUdpEngineGetLocalPort

	arm_func_start GsUdpEngineAddMsgHandler
GsUdpEngineAddMsgHandler: ; 0x022F8A0C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x3c
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl GsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	addeq sp, sp, #0x3c
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldrsb r0, [r8]
	cmp r0, #0
	addeq sp, sp, #0x3c
	moveq r0, #0xa
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldrsb r0, [r7]
	cmp r0, #0
	addeq sp, sp, #0x3c
	moveq r0, #0xa
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r2, [sp, #0x58]
	ldr r1, [sp, #0x5c]
	ldr r0, [sp, #0x60]
	str r2, [sp, #0x24]
	add r3, sp, #0
	str r5, [sp, #0x2c]
	str r1, [sp, #0x30]
	str r0, [sp, #0x28]
	str r6, [sp, #0x34]
	mov r2, #8
_022F8A90:
	ldrb r1, [r8]
	ldrb r0, [r8, #1]
	add r8, r8, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F8A90
	add r3, sp, #0x10
	mov r2, #8
_022F8AB8:
	ldrb r1, [r7]
	ldrb r0, [r7, #1]
	add r7, r7, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F8AB8
	mov r0, #4
	mov r1, #1
	mov r2, #0
	bl ArrayNew_Gsi
	str r0, [sp, #0x20]
	cmp r0, #0
	addeq sp, sp, #0x3c
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r0, [sp, #0x64]
	add r1, sp, #0
	str r0, [sp, #0x38]
	ldr r0, [r4, #8]
	bl ArrayAppend_Gsi
	mov r0, #0
	add sp, sp, #0x3c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	arm_func_end GsUdpEngineAddMsgHandler

	arm_func_start GsUdpEngineRemoveMsgHandler
GsUdpEngineRemoveMsgHandler: ; 0x022F8B1C
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x40
	mov r5, r0
	bl GsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	addeq sp, sp, #0x40
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r5, #0
	ldrnesb r0, [r5]
	cmpne r0, #0
	addeq sp, sp, #0x40
	moveq r0, #0xa
	ldmeqia sp!, {r3, r4, r5, pc}
	add r3, sp, #0x14
	mov r2, #8
_022F8B64:
	ldrb r1, [r5]
	ldrb r0, [r5, #1]
	add r5, r5, #2
	subs r2, r2, #1
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	bne _022F8B64
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #8]
	ldr r2, _022F8BC0 ; =GsUdpMsgHandlerCompare2
	add r1, sp, #4
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _022F8BB4
	ldr r0, [r4, #8]
	bl ArrayDeleteAt_Gsi
_022F8BB4:
	mov r0, #0
	add sp, sp, #0x40
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F8BC0: .word GsUdpMsgHandlerCompare2
	arm_func_end GsUdpEngineRemoveMsgHandler

	arm_func_start GsUdpEngineNoMoreMsgHandlers
GsUdpEngineNoMoreMsgHandlers: ; 0x022F8BC4
	stmdb sp!, {r3, lr}
	bl GsUdpEngineGetEngine
	ldr r1, [r0, #0xc]
	cmp r1, #0
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0, #8]
	bl ArrayLength
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end GsUdpEngineNoMoreMsgHandlers

	arm_func_start GsUdpEngineNoApp
GsUdpEngineNoApp: ; 0x022F8BF4
	stmdb sp!, {r3, lr}
	bl GsUdpEngineGetEngine
	ldr r1, [r0, #0xc]
	cmp r1, #0
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	ldr r1, [r0, #0x14]
	cmp r1, #0
	ldreq r1, [r0, #0x20]
	cmpeq r1, #0
	ldreq r1, [r0, #0x10]
	cmpeq r1, #0
	ldreq r1, [r0, #0x24]
	cmpeq r1, #0
	ldreq r1, [r0, #0x18]
	cmpeq r1, #0
	ldreq r1, [r0, #0x1c]
	cmpeq r1, #0
	ldreq r0, [r0, #0x28]
	cmpeq r0, #0
	movne r0, #0
	moveq r0, #1
	ldmia sp!, {r3, pc}
	arm_func_end GsUdpEngineNoApp

	arm_func_start GsUdpEngineGetPeerOutBufferFreeSpace
GsUdpEngineGetPeerOutBufferFreeSpace: ; 0x022F8C50
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x10
	mov r6, r0
	mov r5, r1
	bl GsUdpEngineGetEngine
	mov r4, r0
	ldr r0, [r4, #0xc]
	cmp r0, #0
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	str r6, [sp, #4]
	strh r5, [sp, #8]
	mov r3, #0
	str r3, [sp]
	ldr r0, [r4, #4]
	ldr r2, _022F8CCC ; =GsUdpRemotePeerCompare
	add r1, sp, #4
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, [r4, #4]
	bl ArrayNth_Gsi
	ldr r0, [r0, #8]
	bl gt2GetOutgoingBufferFreeSpace
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022F8CCC: .word GsUdpRemotePeerCompare
	arm_func_end GsUdpEngineGetPeerOutBufferFreeSpace

	arm_func_start GsXmlWriterGetData
GsXmlWriterGetData: ; 0x022F8CD0
	ldr r0, [r0]
	bx lr
	arm_func_end GsXmlWriterGetData

	arm_func_start GsXmlWriterGetDataLength
GsXmlWriterGetDataLength: ; 0x022F8CD8
	ldr r0, [r0, #4]
	bx lr
	arm_func_end GsXmlWriterGetDataLength

	arm_func_start GhiResizeBuffer
GhiResizeBuffer: ; 0x022F8CE0
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r1, #0
	movle r0, #0
	ldmleia sp!, {r3, r4, r5, pc}
	ldmib r5, {r0, r2}
	add r4, r2, r1
	mov r1, r4
	bl gsirealloc
	cmp r0, #0
	moveq r0, #0
	stmneib r5, {r0, r4}
	movne r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GhiResizeBuffer

	arm_func_start GhiInitBuffer
GhiInitBuffer: ; 0x022F8D20
	stmdb sp!, {r4, lr}
	mov r4, r1
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r4, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r2, #0
	movle r0, #0
	ldmleia sp!, {r4, pc}
	cmp r3, #0
	movle r0, #0
	ldmleia sp!, {r4, pc}
	str r0, [r4]
	mov ip, #0
	str ip, [r4, #4]
	str ip, [r4, #8]
	str ip, [r4, #0xc]
	str ip, [r4, #0x10]
	str r3, [r4, #0x14]
	str ip, [r4, #0x18]
	str ip, [r4, #0x1c]
	mov r0, r4
	mov r1, r2
	str ip, [r4, #0x20]
	bl GhiResizeBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #4]
	mov r1, #0
	strb r1, [r0]
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end GhiInitBuffer

	arm_func_start GhiInitFixedBuffer
GhiInitFixedBuffer: ; 0x022F8DAC
	cmp r0, #0
	moveq r0, #0
	bxeq lr
	cmp r1, #0
	moveq r0, #0
	bxeq lr
	cmp r2, #0
	moveq r0, #0
	bxeq lr
	cmp r3, #0
	movle r0, #0
	bxle lr
	stmia r1, {r0, r2, r3}
	mov r2, #0
	str r2, [r1, #0xc]
	str r2, [r1, #0x10]
	str r2, [r1, #0x14]
	mov r0, #1
	str r0, [r1, #0x18]
	str r0, [r1, #0x1c]
	str r2, [r1, #0x20]
	ldr r1, [r1, #4]
	strb r2, [r1]
	bx lr
	arm_func_end GhiInitFixedBuffer

	arm_func_start GhiInitReadOnlyBuffer
GhiInitReadOnlyBuffer: ; 0x022F8E0C
	cmp r0, #0
	moveq r0, #0
	bxeq lr
	cmp r1, #0
	moveq r0, #0
	bxeq lr
	cmp r2, #0
	moveq r0, #0
	bxeq lr
	cmp r3, #0
	movle r0, #0
	bxle lr
	stmia r1, {r0, r2, r3}
	mov r0, #0
	str r0, [r1, #0x10]
	str r0, [r1, #0x14]
	mov r0, #1
	str r0, [r1, #0x18]
	str r0, [r1, #0x1c]
	str r0, [r1, #0x20]
	str r3, [r1, #0xc]
	bx lr
	arm_func_end GhiInitReadOnlyBuffer

	arm_func_start GhiFreeBuffer
GhiFreeBuffer: ; 0x022F8E64
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldrne r0, [r4, #4]
	cmpne r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r4, #0x1c]
	cmp r1, #0
	bne _022F8E88
	bl gsifree
_022F8E88:
	mov r0, r4
	mov r1, #0
	mov r2, #0x24
	bl memset
	ldmia sp!, {r4, pc}
	arm_func_end GhiFreeBuffer

	arm_func_start GhiAppendDataToBuffer
GhiAppendDataToBuffer: ; 0x022F8E9C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r7, r0
	mov r6, r1
	mov r5, r2
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r6, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r5, #0
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r7, #0x20]
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r5, #0
	bne _022F8EF0
	mov r0, r6
	bl strlen
	mov r5, r0
_022F8EF0:
	ldr r1, [r7, #0xc]
	ldr r0, [r7, #8]
	add r4, r1, r5
	cmp r4, r0
	blt _022F8F6C
_022F8F04:
	ldr r0, [r7, #0x18]
	cmp r0, #0
	beq _022F8F30
	ldr r0, [r7]
	mov r1, #1
	str r1, [r0, #0x120]
	ldr r0, [r7]
	mov r1, #2
	str r1, [r0, #0x3c]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F8F30:
	ldr r1, [r7, #0x14]
	mov r0, r7
	bl GhiResizeBuffer
	cmp r0, #0
	bne _022F8F60
	ldr r0, [r7]
	mov r2, #1
	str r2, [r0, #0x120]
	ldr r1, [r7]
	mov r0, #0
	str r2, [r1, #0x3c]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F8F60:
	ldr r0, [r7, #8]
	cmp r4, r0
	bge _022F8F04
_022F8F6C:
	ldr r3, [r7, #4]
	ldr r0, [r7, #0xc]
	mov r1, r6
	mov r2, r5
	add r0, r3, r0
	bl memcpy
	str r4, [r7, #0xc]
	ldr r0, [r7, #4]
	mov r1, #0
	strb r1, [r0, r4]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GhiAppendDataToBuffer

	arm_func_start GhiEncryptDataToBuffer
GhiEncryptDataToBuffer: ; 0x022F8F9C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0xc
	mov r6, #0
	movs sl, r0
	str r6, [sp, #8]
	mov sb, r1
	mov r8, r2
	addeq sp, sp, #0xc
	moveq r0, r6
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	cmp sb, #0
	addeq sp, sp, #0xc
	moveq r0, r6
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	cmp r8, #0
	addlt sp, sp, #0xc
	movlt r0, r6
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, [sl, #0x20]
	cmp r0, #0
	addne sp, sp, #0xc
	movne r0, r6
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, [sl]
	ldr r0, [r1, #0x194]
	cmp r0, #0
	ldrne r0, [r1, #0x19c]
	cmpne r0, #0
	bne _022F9028
	mov r0, sl
	mov r1, sb
	mov r2, r8
	bl GhiAppendDataToBuffer
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F9028:
	cmp r8, #0
	bne _022F903C
	mov r0, sb
	bl strlen
	mov r8, r0
_022F903C:
	cmp r8, #0
	addeq sp, sp, #0xc
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, [sl, #8]
	ldr r0, [sl, #0xc]
	ldr r5, _022F910C ; =0x00003F01
	sub r0, r1, r0
	str r0, [sp, #8]
	add r4, sp, #8
_022F9064:
	ldr r1, [sl, #0xc]
	ldmia sl, {r0, r2}
	add r1, r2, r1
	stmia sp, {r1, r4}
	cmp r8, r5
	movlt r7, r8
	ldr ip, [r0, #0x1a8]
	mov r3, r8
	add r1, r0, #0x190
	add r2, sb, r6
	movge r7, r5
	blx ip
	cmp r0, #2
	bne _022F90CC
	ldr r1, [sl, #0x14]
	mov r0, sl
	bl GhiResizeBuffer
	cmp r0, #0
	addeq sp, sp, #0xc
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, [sl, #8]
	ldr r0, [sl, #0xc]
	sub r0, r1, r0
	str r0, [sp, #8]
	b _022F90F8
_022F90CC:
	cmp r0, #1
	bne _022F90EC
	ldr r1, [sl, #8]
	ldr r0, [sp, #8]
	add r6, r6, r7
	sub r0, r1, r0
	str r0, [sl, #0xc]
	b _022F90F8
_022F90EC:
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F90F8:
	cmp r6, r8
	blt _022F9064
	mov r0, #1
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F910C: .word 0x00003F01
	arm_func_end GhiEncryptDataToBuffer

	arm_func_start ghiAppendHeaderToBuffer
ghiAppendHeaderToBuffer: ; 0x022F9110
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r2
	mov r2, #0
	mov r5, r0
	bl GhiAppendDataToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, _022F9188 ; =ov00_0231A7E4
	mov r0, r5
	mov r2, #2
	bl GhiAppendDataToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, r5
	mov r1, r4
	mov r2, #0
	bl GhiAppendDataToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, _022F918C ; =ov00_0231A7E8
	mov r0, r5
	mov r2, #2
	bl GhiAppendDataToBuffer
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F9188: .word ov00_0231A7E4
_022F918C: .word ov00_0231A7E8
	arm_func_end ghiAppendHeaderToBuffer

	arm_func_start GhiAppendCharToBuffer
GhiAppendCharToBuffer: ; 0x022F9190
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	mov r4, r1
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r5, #0x20]
	cmp r1, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r2, [r5, #0xc]
	ldr r1, [r5, #8]
	add r2, r2, #1
	cmp r2, r1
	blt _022F9220
	ldr r1, [r5, #0x18]
	cmp r1, #0
	beq _022F91F4
	ldr r0, [r5]
	mov r1, #1
	str r1, [r0, #0x120]
	ldr r0, [r5]
	mov r1, #2
	str r1, [r0, #0x3c]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022F91F4:
	ldr r1, [r5, #0x14]
	bl GhiResizeBuffer
	cmp r0, #0
	bne _022F9220
	ldr r0, [r5]
	mov r2, #1
	str r2, [r0, #0x120]
	ldr r1, [r5]
	mov r0, #0
	str r2, [r1, #0x3c]
	ldmia sp!, {r3, r4, r5, pc}
_022F9220:
	ldr r1, [r5, #4]
	ldr r0, [r5, #0xc]
	mov r2, #0
	strb r4, [r1, r0]
	ldr r1, [r5, #0xc]
	mov r0, #1
	add r3, r1, #1
	str r3, [r5, #0xc]
	ldr r1, [r5, #4]
	strb r2, [r1, r3]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GhiAppendCharToBuffer

	arm_func_start ghiAppendIntToBuffer
ghiAppendIntToBuffer: ; 0x022F924C
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	mov r2, r1
	mov r4, r0
	ldr r1, _022F9280 ; =ov00_0231A7EC
	add r0, sp, #0
	bl OS_SPrintf
	add r1, sp, #0
	mov r0, r4
	mov r2, #0
	bl GhiAppendDataToBuffer
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F9280: .word ov00_0231A7EC
	arm_func_end ghiAppendIntToBuffer

	arm_func_start GhiResetBuffer
GhiResetBuffer: ; 0x022F9284
	mov r2, #0
	str r2, [r0, #0xc]
	str r2, [r0, #0x10]
	ldr r1, [r0, #0x20]
	cmp r1, #0
	ldreq r0, [r0, #4]
	streqb r2, [r0]
	bx lr
	arm_func_end GhiResetBuffer

	arm_func_start GhiSendBufferedData
GhiSendBufferedData: ; 0x022F92A4
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	mov r7, r0
	mov r6, #0
	add r5, sp, #4
	add r4, sp, #0
	mvn r8, #0
_022F92C0:
	ldr r0, [r7, #0x4c]
	mov r1, r6
	mov r2, r5
	mov r3, r4
	bl GSISocketSelect
	cmp r0, r8
	beq _022F92F0
	cmp r0, #1
	bne _022F9328
	ldr r1, [sp]
	cmp r1, #0
	beq _022F9328
_022F92F0:
	mov r1, #1
	mov r2, #5
	str r1, [r7, #0x120]
	sub r1, r2, #6
	cmp r0, r1
	str r2, [r7, #0x3c]
	movne r0, #0
	bne _022F9318
	ldr r0, [r7, #0x4c]
	bl GOAGetLastError
_022F9318:
	add sp, sp, #8
	str r0, [r7, #0x50]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F9328:
	cmp r0, #1
	blt _022F933C
	ldr r0, [sp, #4]
	cmp r0, #0
	bne _022F9348
_022F933C:
	add sp, sp, #8
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F9348:
	ldr r3, [r7, #0x64]
	ldr r1, [r7, #0x58]
	ldr r2, [r7, #0x60]
	mov r0, r7
	add r1, r1, r3
	sub r2, r2, r3
	bl GhiDoSend
	cmp r0, r8
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r1, [r7, #0x64]
	add r1, r1, r0
	str r1, [r7, #0x64]
	ldr r0, [r7, #0x60]
	cmp r1, r0
	blt _022F92C0
	mov r0, #1
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end GhiSendBufferedData

	arm_func_start GhiReadDataFromBufferFixed
GhiReadDataFromBufferFixed: ; 0x022F9398
	stmdb sp!, {r3, r4, r5, lr}
	movs r4, r2
	mov r5, r0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r5, #0xc]
	cmp r0, r4
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, pc}
	ldr ip, [r5, #4]
	ldr r3, [r5, #0x10]
	mov r0, r1
	add r1, ip, r3
	bl memcpy
	ldr r1, [r5, #0x10]
	mov r0, #1
	add r1, r1, r4
	str r1, [r5, #0x10]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GhiReadDataFromBufferFixed

	arm_func_start GhiCallCompletedCallback
GhiCallCompletedCallback: ; 0x022F93E4
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr ip, [r5, #0x44]
	cmp ip, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r5, #0xc]
	cmp r0, #0
	ldreq r4, [r5, #0xe8]
	ldr r0, [r5, #0x48]
	movne r4, #0
	str r0, [sp]
	ldr r0, [r5, #4]
	ldr r1, [r5, #0x3c]
	ldr r3, [r5, #0x124]
	mov r2, r4
	blx ip
	cmp r4, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r0, #0
	moveq r0, #1
	streq r0, [r5, #0x100]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GhiCallCompletedCallback

	arm_func_start GhiCallProgressCallback
GhiCallProgressCallback: ; 0x022F943C
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	mov lr, r0
	ldr ip, [lr, #0x40]
	mov r3, r2
	cmp ip, #0
	addeq sp, sp, #0xc
	ldmeqia sp!, {pc}
	ldr r0, [lr, #0x124]
	mov r2, r1
	str r0, [sp]
	ldr r0, [lr, #0x128]
	str r0, [sp, #4]
	ldr r0, [lr, #0x48]
	str r0, [sp, #8]
	ldr r0, [lr, #4]
	ldr r1, [lr, #0x10]
	blx ip
	add sp, sp, #0xc
	ldmia sp!, {pc}
	arm_func_end GhiCallProgressCallback

	arm_func_start GhiCallPostCallback
GhiCallPostCallback: ; 0x022F948C
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	mov r4, r0
	ldr r0, [r4, #0x174]
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #0x164]
	bl ArrayLength
	str r0, [sp]
	ldr r0, [r4, #0x48]
	str r0, [sp, #4]
	ldr r0, [r4, #4]
	ldr r1, [r4, #0x16c]
	ldr r2, [r4, #0x170]
	ldr r3, [r4, #0x168]
	ldr ip, [r4, #0x174]
	blx ip
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	arm_func_end GhiCallPostCallback

	arm_func_start ghiCreateLock
ghiCreateLock: ; 0x022F94DC
	bx lr
	arm_func_end ghiCreateLock

	arm_func_start ghiFreeLock
ghiFreeLock: ; 0x022F94E0
	bx lr
	arm_func_end ghiFreeLock

	arm_func_start ghiLock
ghiLock: ; 0x022F94E4
	bx lr
	arm_func_end ghiLock

	arm_func_start ghiUnlock
ghiUnlock: ; 0x022F94E8
	bx lr
	arm_func_end ghiUnlock

	arm_func_start GhiDecryptReceivedData
GhiDecryptReceivedData: ; 0x022F94EC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r1, #0
	mov r6, r0
	str r1, [sp, #0xc]
	str r1, [sp, #8]
	add r5, sp, #8
	add r4, sp, #0xc
_022F950C:
	ldr ip, [r6, #0xd0]
	ldr r0, [r6, #0xcc]
	ldr r2, [r6, #0xc4]
	sub r0, r0, ip
	str r0, [sp, #0xc]
	ldr r3, [r6, #0xa8]
	ldr r0, [r6, #0xa4]
	ldr r1, [r6, #0xa0]
	sub r0, r0, r3
	str r0, [sp, #8]
	add r0, r1, r3
	stmia sp, {r0, r5}
	ldr lr, [r6, #0x1ac]
	mov r0, r6
	mov r3, r4
	add r1, r6, #0x190
	add r2, r2, ip
	blx lr
	mov r7, r0
	cmp r7, #2
	bne _022F9580
	ldr r1, [r6, #0xb0]
	add r0, r6, #0x9c
	bl GhiResizeBuffer
	cmp r0, #0
	bne _022F9590
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F9580:
	cmp r7, #3
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022F9590:
	cmp r7, #2
	ldreq r0, [sp, #8]
	cmpeq r0, #0
	beq _022F950C
	ldr r1, [sp, #0xc]
	ldr r0, [r6, #0xcc]
	cmp r1, r0
	addgt sp, sp, #0x10
	movgt r0, #0
	ldmgtia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r6, #0xd0]
	add r0, r0, r1
	str r0, [r6, #0xd0]
	ldr r1, [r6, #0xa8]
	ldr r0, [sp, #8]
	add r0, r1, r0
	str r0, [r6, #0xa8]
	ldr r0, [sp, #8]
	cmp r0, #0
	bgt _022F950C
	ldr r1, [r6, #0xd0]
	cmp r1, #0xff
	ble _022F9620
	ldr r0, [r6, #0xcc]
	subs r4, r0, r1
	bne _022F9604
	add r0, r6, #0xc0
	bl GhiResetBuffer
	b _022F9620
_022F9604:
	ldr r0, [r6, #0xc4]
	mov r2, r4
	add r1, r0, r1
	bl memmove
	mov r0, #0
	str r0, [r6, #0xd0]
	str r4, [r6, #0xcc]
_022F9620:
	mov r0, #1
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GhiDecryptReceivedData

	arm_func_start GhiDoReceive
GhiDoReceive: ; 0x022F962C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r5, r2
	ldr r2, [r5]
	ldr r0, [r7, #0x158]
	mov r6, r1
	cmp r0, #0
	sub r4, r2, #1
	beq _022F9680
	bl current_time_gsi
	ldr r1, _022F9730 ; =ov00_0231A7F0
	ldr r3, [r7, #0x15c]
	ldr r2, [r1]
	add r2, r3, r2
	cmp r0, r2
	movlo r0, #1
	ldmloia sp!, {r3, r4, r5, r6, r7, pc}
	str r0, [r7, #0x15c]
	ldr r0, [r1, #4]
	cmp r4, r0
	movge r4, r0
_022F9680:
	ldr r0, [r7, #0x4c]
	mov r1, r6
	mov r2, r4
	mov r3, #0
	bl SocketRecv
	mvn r1, #0
	cmp r0, r1
	bne _022F9704
	ldr r0, [r7, #0x4c]
	bl GOAGetLastError
	mvn r2, #0x37
	cmp r0, r2
	bne _022F96C4
	mov r0, #1
	str r0, [r7, #0x154]
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F96C4:
	add r1, r2, #0x32
	cmp r0, r1
	addne r1, r2, #0x1e
	cmpne r0, r1
	subne r1, r2, #0x14
	cmpne r0, r1
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r2, #1
	str r2, [r7, #0x120]
	mov r1, #5
	str r1, [r7, #0x3c]
	str r0, [r7, #0x50]
	str r2, [r7, #0x154]
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F9704:
	cmp r0, #0
	bne _022F971C
	mov r0, #1
	str r0, [r7, #0x154]
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F971C:
	mov r1, #0
	strb r1, [r6, r0]
	str r0, [r5]
	mov r0, r1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022F9730: .word ov00_0231A7F0
	arm_func_end GhiDoReceive

	arm_func_start GhiDoSend
GhiDoSend: ; 0x022F9734
	stmdb sp!, {r4, lr}
	mov r4, r0
	cmp r1, #0
	cmpne r2, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #0x4c]
	mov r3, #0
	bl SocketSend
	mvn r1, #0
	cmp r0, r1
	bne _022F97A8
	ldr r0, [r4, #0x4c]
	bl GOAGetLastError
	mvn r2, #5
	cmp r0, r2
	subne r1, r2, #0x14
	cmpne r0, r1
	subne r1, r2, #0x46
	cmpne r0, r1
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	mov r1, #1
	str r1, [r4, #0x120]
	mov r1, #5
	str r1, [r4, #0x3c]
	str r0, [r4, #0x50]
	sub r0, r1, #6
	ldmia sp!, {r4, pc}
_022F97A8:
	ldr r1, [r4, #0x10]
	cmp r1, #6
	ldreq r1, [r4, #0x17c]
	cmpeq r1, #0
	ldreq r1, [r4, #0x16c]
	addeq r1, r1, r0
	streq r1, [r4, #0x16c]
	ldmia sp!, {r4, pc}
	arm_func_end GhiDoSend

	arm_func_start GhiTrySendThenBuffer
GhiTrySendThenBuffer: ; 0x022F97C8
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r0, [r6, #0x194]
	mov r5, r1
	mov r4, r2
	cmp r0, #0
	mov r3, #0
	beq _022F9840
	ldr r0, [r6, #0x19c]
	cmp r0, #1
	bne _022F9840
	add r0, r6, #0x54
	bl GhiEncryptDataToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r0, r6
	bl GhiSendBufferedData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r1, [r6, #0x64]
	ldr r0, [r6, #0x60]
	cmp r1, r0
	movlt r0, #2
	ldmltia sp!, {r4, r5, r6, pc}
	add r0, r6, #0x54
	bl GhiResetBuffer
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_022F9840:
	ldr r1, [r6, #0x64]
	ldr r0, [r6, #0x60]
	cmp r1, r0
	blt _022F9880
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl GhiDoSend
	mov r3, r0
	mvn r0, #0
	cmp r3, r0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	cmp r3, r4
	moveq r0, #1
	ldmeqia sp!, {r4, r5, r6, pc}
_022F9880:
	add r0, r6, #0x54
	add r1, r5, r3
	sub r2, r4, r3
	bl GhiAppendDataToBuffer
	cmp r0, #0
	moveq r0, #0
	movne r0, #2
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end GhiTrySendThenBuffer

	arm_func_start GhiFindFreeSlot
GhiFindFreeSlot: ; 0x022F98A0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r1, _022F9988 ; =ov00_023289B0
	mov r0, #0
	ldr r3, [r1]
	cmp r3, #0
	arm_func_end GhiFindFreeSlot

	arm_func_start ov00_022F98B4
ov00_022F98B4: ; 0x022F98B4
	ble _022F98D8
	ldr r2, [r1, #0xc]
_022F98BC:
	ldr r1, [r2, r0, lsl #2]
	ldr r1, [r1]
	cmp r1, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	add r0, r0, #1
	cmp r0, r3
	blt _022F98BC
_022F98D8:
	ldr r0, _022F9988 ; =ov00_023289B0
	ldr r6, [r0]
	ldr r0, [r0, #0xc]
	add r5, r6, #4
	mov r1, r5, lsl #2
	bl gsirealloc
	cmp r0, #0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldr r8, _022F9988 ; =ov00_023289B0
	mov r7, r6
	str r0, [r8, #0xc]
	cmp r6, r5
	bge _022F9978
	mov sb, #0
	mov r4, #0x1b4
_022F9918:
	mov r0, r4
	bl gsimalloc
	ldr r1, [r8, #0xc]
	str r0, [r1, r7, lsl #2]
	ldr r0, [r8, #0xc]
	ldr r0, [r0, r7, lsl #2]
	cmp r0, #0
	bne _022F9968
	sub r7, r7, #1
	cmp r7, r6
	blt _022F9960
	ldr r4, _022F9988 ; =ov00_023289B0
_022F9948:
	ldr r0, [r4, #0xc]
	ldr r0, [r0, r7, lsl #2]
	bl gsifree
	sub r7, r7, #1
	cmp r7, r6
	bge _022F9948
_022F9960:
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022F9968:
	add r7, r7, #1
	str sb, [r0]
	cmp r7, r5
	blt _022F9918
_022F9978:
	ldr r1, _022F9988 ; =ov00_023289B0
	mov r0, r6
	str r5, [r1]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022F9988: .word ov00_023289B0
	arm_func_end ov00_022F98B4

	arm_func_start GhiNewConnection
GhiNewConnection: ; 0x022F998C
	stmdb sp!, {r3, r4, r5, lr}
	bl ghiLock
	bl GhiFindFreeSlot
	mov r5, r0
	mvn r0, #0
	cmp r5, r0
	bne _022F99B4
	bl ghiUnlock
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022F99B4:
	ldr r0, _022F9B3C ; =ov00_023289B0
	mov r1, #0
	ldr r0, [r0, #0xc]
	mov r2, #0x1b4
	ldr r4, [r0, r5, lsl #2]
	mov r0, r4
	bl memset
	mov r0, #1
	str r0, [r4]
	ldr r0, _022F9B3C ; =ov00_023289B0
	str r5, [r4, #4]
	ldr r2, [r0, #8]
	mov ip, #0
	add r1, r2, #1
	str r1, [r0, #8]
	str r2, [r4, #8]
	str ip, [r4, #0xc]
	str ip, [r4, #0x10]
	str ip, [r4, #0x14]
	str ip, [r4, #0x18]
	str ip, [r4, #0x1c]
	strh ip, [r4, #0x20]
	str ip, [r4, #0x24]
	str ip, [r4, #0x2c]
	str ip, [r4, #0x30]
	str ip, [r4, #0x34]
	str ip, [r4, #0x38]
	str ip, [r4, #0x3c]
	str ip, [r4, #0x40]
	str ip, [r4, #0x44]
	str ip, [r4, #0x48]
	sub r0, ip, #1
	str r0, [r4, #0x4c]
	str ip, [r4, #0x50]
	str ip, [r4, #0x108]
	str ip, [r4, #0x10c]
	str ip, [r4, #0x110]
	str ip, [r4, #0x114]
	str ip, [r4, #0x118]
	str ip, [r4, #0x11c]
	str ip, [r4, #0x120]
	str ip, [r4, #0x124]
	str r0, [r4, #0x128]
	str ip, [r4, #0x12c]
	str ip, [r4, #0x130]
	str ip, [r4, #0x134]
	str ip, [r4, #0x150]
	str ip, [r4, #0x158]
	str ip, [r4, #0x15c]
	str ip, [r4, #0x160]
	mov r0, #0x1f4
	str r0, [r4, #0x184]
	add r0, r4, #0x100
	mov r1, #0x50
	strh r1, [r0, #0x8c]
	str ip, [r4, #0x188]
	str ip, [r4, #0x190]
	mov r0, r4
	add r1, r4, #0x54
	mov r2, #0x800
	mov r3, #0x1000
	str ip, [r4, #0x1b0]
	bl GhiInitBuffer
	cmp r0, #0
	beq _022F9ACC
	mov r0, r4
	add r1, r4, #0x78
	mov r2, #0x800
	mov r3, #0x400
	bl GhiInitBuffer
_022F9ACC:
	cmp r0, #0
	beq _022F9AE8
	mov r2, #0x800
	mov r0, r4
	mov r3, r2
	add r1, r4, #0x9c
	bl GhiInitBuffer
_022F9AE8:
	cmp r0, #0
	beq _022F9B04
	mov r0, r4
	add r1, r4, #0xc0
	mov r2, #0x800
	mov r3, #0x400
	bl GhiInitBuffer
_022F9B04:
	cmp r0, #0
	bne _022F9B20
	mov r0, r4
	bl GhiFreeConnection
	bl ghiUnlock
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022F9B20:
	ldr r0, _022F9B3C ; =ov00_023289B0
	ldr r1, [r0, #4]
	add r1, r1, #1
	str r1, [r0, #4]
	bl ghiUnlock
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F9B3C: .word ov00_023289B0
	arm_func_end GhiNewConnection

	arm_func_start GhiFreeConnection
GhiFreeConnection: ; 0x022F9B40
	stmdb sp!, {r4, lr}
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	movlt r0, #0
	ldmltia sp!, {r4, pc}
	ldr r0, _022F9C8C ; =ov00_023289B0
	ldr r0, [r0]
	cmp r1, r0
	movge r0, #0
	ldmgeia sp!, {r4, pc}
	bl ghiLock
	ldr r0, [r4, #0x14]
	bl gsifree
	ldr r0, [r4, #0x18]
	bl gsifree
	ldr r0, [r4, #0x24]
	bl gsifree
	ldr r0, [r4, #0x2c]
	bl gsifree
	ldr r0, [r4, #0x12c]
	bl gsifree
	ldr r0, [r4, #0x188]
	bl gsifree
	ldr r0, [r4, #0x4c]
	mvn r1, #0
	cmp r0, r1
	beq _022F9BD8
	mov r1, #2
	bl shutdown
	ldr r0, [r4, #0x4c]
	bl SocketClose
_022F9BD8:
	add r0, r4, #0x54
	bl GhiFreeBuffer
	add r0, r4, #0x78
	bl GhiFreeBuffer
	add r0, r4, #0x9c
	bl GhiFreeBuffer
	add r0, r4, #0xc0
	bl GhiFreeBuffer
	add r0, r4, #0xe4
	bl GhiFreeBuffer
	ldr r0, [r4, #0x164]
	cmp r0, #0
	beq _022F9C14
	mov r0, r4
	bl GhiPostCleanupState
_022F9C14:
	ldr r0, [r4, #0x160]
	cmp r0, #0
	beq _022F9C3C
	bl GhiIsPostAutoFree
	cmp r0, #0
	beq _022F9C3C
	ldr r0, [r4, #0x160]
	bl ghiFreePost
	mov r0, #0
	str r0, [r4, #0x160]
_022F9C3C:
	ldr r0, [r4, #0x198]
	cmp r0, #0
	beq _022F9C68
	ldr r2, [r4, #0x1a4]
	cmp r2, #0
	beq _022F9C60
	mov r0, r4
	add r1, r4, #0x190
	blx r2
_022F9C60:
	mov r0, #0
	str r0, [r4, #0x198]
_022F9C68:
	mov r1, #0
	ldr r0, _022F9C8C ; =ov00_023289B0
	str r1, [r4]
	ldr r1, [r0, #4]
	sub r1, r1, #1
	str r1, [r0, #4]
	bl ghiUnlock
	mov r0, #1
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F9C8C: .word ov00_023289B0
	arm_func_end GhiFreeConnection

	arm_func_start GhiRequestToConnection
GhiRequestToConnection: ; 0x022F9C90
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl ghiLock
	cmp r4, #0
	blt _022F9CB4
	ldr r0, _022F9CE0 ; =ov00_023289B0
	ldr r1, [r0]
	cmp r4, r1
	blt _022F9CC0
_022F9CB4:
	bl ghiUnlock
	mov r0, #0
	ldmia sp!, {r4, pc}
_022F9CC0:
	ldr r0, [r0, #0xc]
	ldr r4, [r0, r4, lsl #2]
	ldr r0, [r4]
	cmp r0, #0
	moveq r4, #0
	bl ghiUnlock
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F9CE0: .word ov00_023289B0
	arm_func_end GhiRequestToConnection

	arm_func_start GhiEnumConnections
GhiEnumConnections: ; 0x022F9CE4
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _022F9D44 ; =ov00_023289B0
	mov r4, r0
	ldr r0, [r1, #4]
	cmp r0, #0
	ldmleia sp!, {r4, r5, r6, pc}
	bl ghiLock
	ldr r5, _022F9D44 ; =ov00_023289B0
	mov r6, #0
	ldr r0, [r5]
	cmp r0, #0
	ble _022F9D3C
_022F9D14:
	ldr r0, [r5, #0xc]
	ldr r0, [r0, r6, lsl #2]
	ldr r1, [r0]
	cmp r1, #0
	beq _022F9D2C
	blx r4
_022F9D2C:
	ldr r0, [r5]
	add r6, r6, #1
	cmp r6, r0
	blt _022F9D14
_022F9D3C:
	bl ghiUnlock
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022F9D44: .word ov00_023289B0
	arm_func_end GhiEnumConnections

	arm_func_start GhiRedirectConnection
GhiRedirectConnection: ; 0x022F9D48
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0
	str r0, [r4, #0x10]
	ldr r0, [r4, #0x1b0]
	cmp r0, #0
	beq _022F9D78
	bl GsiCancelResolvingHostname
	ldr r0, [r4, #0x1b0]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x1b0]
_022F9D78:
	ldr r0, [r4, #0x14]
	bl gsifree
	ldr r1, [r4, #0x12c]
	mov r0, #0
	str r1, [r4, #0x14]
	str r0, [r4, #0x12c]
	ldr r0, [r4, #0x18]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x18]
	str r0, [r4, #0x1c]
	strh r0, [r4, #0x20]
	ldr r0, [r4, #0x24]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x24]
	ldr r0, [r4, #0x4c]
	mov r1, #2
	bl shutdown
	ldr r0, [r4, #0x4c]
	bl SocketClose
	mvn r1, #0
	add r0, r4, #0x54
	str r1, [r4, #0x4c]
	bl GhiResetBuffer
	add r0, r4, #0x78
	bl GhiResetBuffer
	add r0, r4, #0x9c
	bl GhiResetBuffer
	add r0, r4, #0xc0
	bl GhiResetBuffer
	mov r0, #0
	str r0, [r4, #0x10c]
	str r0, [r4, #0x110]
	str r0, [r4, #0x114]
	str r0, [r4, #0x118]
	str r0, [r4, #0x11c]
	str r0, [r4, #0x154]
	ldr r0, [r4, #0x198]
	cmp r0, #0
	beq _022F9E5C
	ldr r2, [r4, #0x1a4]
	cmp r2, #0
	beq _022F9E34
	mov r0, r4
	add r1, r4, #0x190
	blx r2
_022F9E34:
	mov r0, #0
	str r0, [r4, #0x198]
	ldr r1, [r4, #0x14]
	ldr r0, _022F9E6C ; =ov00_0231A7F8
	mov r2, #8
	bl strncmp
	cmp r0, #0
	movne r0, #0
	strne r0, [r4, #0x194]
	strne r0, [r4, #0x190]
_022F9E5C:
	ldr r0, [r4, #0x130]
	add r0, r0, #1
	str r0, [r4, #0x130]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F9E6C: .word ov00_0231A7F8
	arm_func_end GhiRedirectConnection

	arm_func_start GhiCleanupConnections
GhiCleanupConnections: ; 0x022F9E70
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _022F9EE0 ; =ov00_023289B0
	ldr r0, [r0, #0xc]
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, _022F9EE4 ; =GhiFreeConnection
	bl GhiEnumConnections
	ldr r4, _022F9EE0 ; =ov00_023289B0
	mov r5, #0
	ldr r0, [r4]
	cmp r0, #0
	ble _022F9EBC
_022F9EA0:
	ldr r0, [r4, #0xc]
	ldr r0, [r0, r5, lsl #2]
	bl gsifree
	ldr r0, [r4]
	add r5, r5, #1
	cmp r5, r0
	blt _022F9EA0
_022F9EBC:
	ldr r0, _022F9EE0 ; =ov00_023289B0
	ldr r0, [r0, #0xc]
	bl gsifree
	ldr r0, _022F9EE0 ; =ov00_023289B0
	mov r1, #0
	str r1, [r0, #0xc]
	str r1, [r0]
	str r1, [r0, #4]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F9EE0: .word ov00_023289B0
_022F9EE4: .word GhiFreeConnection
	arm_func_end GhiCleanupConnections

	arm_func_start GhttpSetRequestEncryptionEngine
GhttpSetRequestEncryptionEngine: ; 0x022F9EE8
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r1
	bl GhiRequestToConnection
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r4, #0x194]
	cmp r1, r5
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r4, #0x190]
	cmp r0, #0
	cmpne r1, r5
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	cmp r5, #0
	bne _022F9F48
	ldr r0, [r4, #0x14]
	ldr r1, _022F9F9C ; =ov00_0231A804
	mov r2, #8
	bl strncmp
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
_022F9F48:
	str r5, [r4, #0x194]
	cmp r5, #0
	bne _022F9F64
	mov r0, #0
	str r0, [r4, #0x190]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
_022F9F64:
	mov r2, #0
	ldr r1, _022F9FA0 ; =GhttpEncryptorSslInitFunc
	str r2, [r4, #0x190]
	ldr r0, _022F9FA4 ; =GhttpEncryptorSslCleanupFunc
	str r1, [r4, #0x1a0]
	ldr r1, _022F9FA8 ; =GhttpEncryptorSslEncryptFunc
	str r0, [r4, #0x1a4]
	ldr r0, _022F9FAC ; =GhttpEncryptorSslDecryptFunc
	str r1, [r4, #0x1a8]
	str r0, [r4, #0x1ac]
	str r2, [r4, #0x198]
	str r2, [r4, #0x19c]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F9F9C: .word ov00_0231A804
_022F9FA0: .word GhttpEncryptorSslInitFunc
_022F9FA4: .word GhttpEncryptorSslCleanupFunc
_022F9FA8: .word GhttpEncryptorSslEncryptFunc
_022F9FAC: .word GhttpEncryptorSslDecryptFunc
	arm_func_end GhttpSetRequestEncryptionEngine

	arm_func_start GhiEncryptorWriteNboLength
GhiEncryptorWriteNboLength: ; 0x022F9FB0
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov ip, r1, lsr #0x18
	mov r4, r1, lsl #0x18
	mov r3, r1, lsr #8
	mov lr, r1, lsl #8
	and r1, r3, #0xff00
	and ip, ip, #0xff
	and r3, lr, #0xff0000
	orr r1, ip, r1
	orr r1, r3, r1
	and r4, r4, #0xff000000
	orr r1, r4, r1
	str r1, [sp]
	cmp r2, #4
	add r3, sp, #0
	addhi sp, sp, #4
	ldmhiia sp!, {r3, r4, pc}
	rsb r1, r2, #4
	add r1, r3, r1
	bl memcpy
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end GhiEncryptorWriteNboLength

	arm_func_start GhiEncryptorReadNboLength
GhiEncryptorReadNboLength: ; 0x022FA00C
	stmdb sp!, {r4, lr}
	mov r4, r1
	cmp r2, #4
	movhi r0, #0
	ldmhiia sp!, {r4, pc}
	rsb r1, r2, #4
	add r1, r4, r1
	bl GhiReadDataFromBufferFixed
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr ip, [r4]
	mov r0, #1
	mov r2, ip, lsr #0x18
	mov r1, ip, lsr #8
	mov r3, ip, lsl #8
	mov ip, ip, lsl #0x18
	and r2, r2, #0xff
	and r1, r1, #0xff00
	and r3, r3, #0xff0000
	orr r1, r2, r1
	and r2, ip, #0xff000000
	orr r1, r3, r1
	orr r1, r2, r1
	str r1, [r4]
	ldmia sp!, {r4, pc}
	arm_func_end GhiEncryptorReadNboLength

	arm_func_start GhiEncryptorParseAsn1Sequence
GhiEncryptorParseAsn1Sequence: ; 0x022FA074
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r4, r1
	mov r3, #0
	add r1, sp, #0
	mov r2, #1
	mov r5, r0
	strb r3, [sp]
	bl GhiReadDataFromBufferFixed
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldrsb r0, [sp]
	cmp r0, #0x30
	addne sp, sp, #8
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	add r1, sp, #0
	mov r0, r5
	mov r2, #1
	bl GhiReadDataFromBufferFixed
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldrsb r2, [sp]
	and r0, r2, #0x80
	cmp r0, #0x80
	bne _022FA144
	eor r0, r2, #0x80
	strb r0, [sp]
	ldrsb r2, [sp]
	mov r3, #0
	add r1, sp, #4
	mov r0, r5
	str r3, [sp, #4]
	bl GhiEncryptorReadNboLength
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r5, #0xc]
	ldr r0, [r5, #0x10]
	ldr r2, [sp, #4]
	sub r0, r1, r0
	cmp r2, r0
	movgt r0, #0
	add sp, sp, #8
	strle r2, [r4]
	movle r0, #1
	ldmia sp!, {r3, r4, r5, pc}
_022FA144:
	ldr r1, [r5, #0xc]
	ldr r0, [r5, #0x10]
	sub r0, r1, r0
	cmp r2, r0
	movgt r0, #0
	strle r2, [r4]
	movle r0, #1
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GhiEncryptorParseAsn1Sequence

	arm_func_start GhttpEncryptorGenerateEncryptionKeys
GhttpEncryptorGenerateEncryptionKeys: ; 0x022FA168
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x114
	mov r4, r0
	add r0, sp, #0xac
	bl Sha1Reset_Gsi
	ldr r1, _022FA698 ; =ov00_0231A810
	add r0, sp, #0xac
	mov r2, #1
	bl Sha1Input_Ghi
	add r1, r4, #0x2a4
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x30
	bl Sha1Input_Ghi
	add r1, r4, #0x284
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl Sha1Input_Ghi
	add r1, r4, #0x264
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl Sha1Input_Ghi
	add r0, sp, #0xac
	add r1, sp, #0x40
	bl Sha1Result_Gsi
	add r0, sp, #0x54
	bl MD5Init_Ghi
	add r1, r4, #0x2a4
	add r0, sp, #0x54
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update_Ghi
	add r0, sp, #0x54
	add r1, sp, #0x40
	mov r2, #0x14
	bl MD5Update_Ghi
	add r0, r4, #0x2d4
	add r0, r0, #0x400
	add r1, sp, #0x54
	bl MD5Final_Ghi
	add r0, sp, #0xac
	bl Sha1Reset_Gsi
	ldr r1, _022FA69C ; =ov00_0231A814
	add r0, sp, #0xac
	mov r2, #2
	bl Sha1Input_Ghi
	add r1, r4, #0x2a4
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x30
	bl Sha1Input_Ghi
	add r1, r4, #0x284
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl Sha1Input_Ghi
	add r1, r4, #0x264
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl Sha1Input_Ghi
	add r0, sp, #0xac
	add r1, sp, #0x40
	bl Sha1Result_Gsi
	add r0, sp, #0x54
	bl MD5Init_Ghi
	add r1, r4, #0x2a4
	add r0, sp, #0x54
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update_Ghi
	add r0, sp, #0x54
	add r1, sp, #0x40
	mov r2, #0x14
	bl MD5Update_Ghi
	add r0, r4, #0x2e4
	add r0, r0, #0x400
	add r1, sp, #0x54
	bl MD5Final_Ghi
	add r0, sp, #0xac
	bl Sha1Reset_Gsi
	ldr r1, _022FA6A0 ; =ov00_0231A818
	add r0, sp, #0xac
	mov r2, #3
	bl Sha1Input_Ghi
	add r1, r4, #0x2a4
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x30
	bl Sha1Input_Ghi
	add r1, r4, #0x284
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl Sha1Input_Ghi
	add r1, r4, #0x264
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl Sha1Input_Ghi
	add r0, sp, #0xac
	add r1, sp, #0x40
	bl Sha1Result_Gsi
	add r0, sp, #0x54
	bl MD5Init_Ghi
	add r1, r4, #0x2a4
	add r0, sp, #0x54
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update_Ghi
	add r0, sp, #0x54
	add r1, sp, #0x40
	mov r2, #0x14
	bl MD5Update_Ghi
	add r0, r4, #0x2f4
	add r0, r0, #0x400
	add r1, sp, #0x54
	bl MD5Final_Ghi
	add r0, sp, #0xac
	bl Sha1Reset_Gsi
	ldr r1, _022FA698 ; =ov00_0231A810
	add r0, sp, #0xac
	mov r2, #1
	bl Sha1Input_Ghi
	add r1, r4, #0x2d4
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x30
	bl Sha1Input_Ghi
	add r1, r4, #0x264
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl Sha1Input_Ghi
	add r1, r4, #0x284
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl Sha1Input_Ghi
	add r0, sp, #0xac
	add r1, sp, #0x40
	bl Sha1Result_Gsi
	add r0, sp, #0x54
	bl MD5Init_Ghi
	add r1, r4, #0x2d4
	add r0, sp, #0x54
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update_Ghi
	add r0, sp, #0x54
	add r1, sp, #0x40
	mov r2, #0x14
	bl MD5Update_Ghi
	add r0, sp, #0
	add r1, sp, #0x54
	bl MD5Final_Ghi
	add r0, sp, #0xac
	bl Sha1Reset_Gsi
	ldr r1, _022FA69C ; =ov00_0231A814
	add r0, sp, #0xac
	mov r2, #2
	bl Sha1Input_Ghi
	add r1, r4, #0x2d4
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x30
	bl Sha1Input_Ghi
	add r1, r4, #0x264
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl Sha1Input_Ghi
	add r1, r4, #0x284
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl Sha1Input_Ghi
	add r0, sp, #0xac
	add r1, sp, #0x40
	bl Sha1Result_Gsi
	add r0, sp, #0x54
	bl MD5Init_Ghi
	add r1, r4, #0x2d4
	add r0, sp, #0x54
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update_Ghi
	add r0, sp, #0x54
	add r1, sp, #0x40
	mov r2, #0x14
	bl MD5Update_Ghi
	add r0, sp, #0x10
	add r1, sp, #0x54
	bl MD5Final_Ghi
	add r0, sp, #0xac
	bl Sha1Reset_Gsi
	ldr r1, _022FA6A0 ; =ov00_0231A818
	add r0, sp, #0xac
	mov r2, #3
	bl Sha1Input_Ghi
	add r0, r4, #0x2d4
	add r1, r0, #0x400
	add r0, sp, #0xac
	mov r2, #0x30
	bl Sha1Input_Ghi
	add r1, r4, #0x264
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl Sha1Input_Ghi
	add r1, r4, #0x284
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl Sha1Input_Ghi
	add r0, sp, #0xac
	add r1, sp, #0x40
	bl Sha1Result_Gsi
	add r0, sp, #0x54
	bl MD5Init_Ghi
	add r1, r4, #0x2d4
	add r0, sp, #0x54
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update_Ghi
	add r0, sp, #0x54
	add r1, sp, #0x40
	mov r2, #0x14
	bl MD5Update_Ghi
	add r0, sp, #0x20
	add r1, sp, #0x54
	bl MD5Final_Ghi
	add r0, sp, #0xac
	bl Sha1Reset_Gsi
	ldr r1, _022FA6A4 ; =ov00_0231A81C
	add r0, sp, #0xac
	mov r2, #4
	bl Sha1Input_Ghi
	add r1, r4, #0x2d4
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x30
	bl Sha1Input_Ghi
	add r1, r4, #0x264
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl Sha1Input_Ghi
	add r1, r4, #0x284
	add r0, sp, #0xac
	add r1, r1, #0x400
	mov r2, #0x20
	bl Sha1Input_Ghi
	add r0, sp, #0xac
	add r1, sp, #0x40
	bl Sha1Result_Gsi
	add r0, sp, #0x54
	bl MD5Init_Ghi
	add r1, r4, #0x2d4
	add r0, sp, #0x54
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update_Ghi
	add r0, sp, #0x54
	add r1, sp, #0x40
	mov r2, #0x14
	bl MD5Update_Ghi
	add r0, sp, #0x30
	add r1, sp, #0x54
	bl MD5Final_Ghi
	add ip, r4, #0x320
	add r3, sp, #0
	mov r2, #8
_022FA5B4:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	bne _022FA5B4
	add r3, sp, #0x10
	add ip, r4, #0x334
	mov r2, #8
_022FA5E0:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	bne _022FA5E0
	add r3, sp, #0x20
	add ip, r4, #0x348
	mov r2, #8
_022FA60C:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	bne _022FA60C
	add r3, sp, #0x30
	add ip, r4, #0x358
	mov r2, #8
_022FA638:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	bne _022FA638
	mov r0, #0x10
	str r0, [r4, #0x388]
	str r0, [r4, #0x38c]
	str r0, [r4, #0x390]
	str r0, [r4, #0x394]
	ldr r2, [r4, #0x390]
	add r0, r4, #0x3a0
	add r1, r4, #0x348
	bl RC4Init_Gsi
	add r0, r4, #0xa2
	ldr r2, [r4, #0x394]
	add r0, r0, #0x400
	add r1, r4, #0x358
	bl RC4Init_Gsi
	add sp, sp, #0x114
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022FA698: .word ov00_0231A810
_022FA69C: .word ov00_0231A814
_022FA6A0: .word ov00_0231A818
_022FA6A4: .word ov00_0231A81C
	arm_func_end GhttpEncryptorGenerateEncryptionKeys

	arm_func_start GhttpEncryptorSslInitFunc
GhttpEncryptorSslInitFunc: ; 0x022FA6A8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x34
	mov r6, r0
	ldr r2, [r6, #0x5c]
	ldr r0, [r6, #0x60]
	mov r5, r1
	sub r0, r2, r0
	cmp r0, #0x32
	addlo sp, sp, #0x34
	movlo r0, #2
	ldmloia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldr r0, _022FA8A8 ; =0x00000704
	bl gsimalloc
	cmp r0, #0
	str r0, [r5]
	addeq sp, sp, #0x34
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldr r2, _022FA8A8 ; =0x00000704
	mov r1, #0
	bl memset
	ldr r4, [r5]
	mov r1, #1
	add r0, r4, #0x1a4
	str r1, [r5, #8]
	mov r1, #0
	add r0, r0, #0x400
	str r1, [r5, #0xc]
	bl MD5Init_Ghi
	add r0, r4, #0x1fc
	add r0, r0, #0x400
	bl Sha1Reset_Gsi
	mov r0, #0x16
	mov r1, #3
	mov r2, #0
	strb r0, [sp]
	strb r1, [sp, #1]
	strb r2, [sp, #2]
	add r0, sp, #3
	mov r1, #0x2d
	mov r2, #2
	bl GhiEncryptorWriteNboLength
	mov r0, #1
	strb r0, [sp, #5]
	mov r0, #0
	mov r2, #3
	strb r0, [sp, #0xa]
	add r0, sp, #6
	mov r1, #0x29
	strb r2, [sp, #9]
	bl GhiEncryptorWriteNboLength
	add r0, sp, #0xb
	mov r1, #0
	mov r2, #4
	bl GhiEncryptorWriteNboLength
	bl current_time_gsi
	bl Util_RandSeed
	mov r8, #0
	add sb, sp, #0
	mov r7, r8
	mov r5, #0xff
_022FA79C:
	mov r0, r7
	mov r1, r5
	bl Util_RandInt
	add r8, r8, #1
	strb r0, [sb, #0xf]
	cmp r8, #0x1c
	add sb, sb, #1
	blt _022FA79C
	add ip, sp, #0xb
	ldrb r2, [ip]
	ldrb r1, [ip, #1]
	add r0, r4, #0x288
	add r5, r0, #0x400
	strb r2, [r4, #0x684]
	strb r1, [r4, #0x685]
	ldrb r1, [ip, #2]
	ldrb r0, [ip, #3]
	add r3, sp, #0xf
	mov r2, #0xe
	strb r1, [r4, #0x686]
	strb r0, [r4, #0x687]
_022FA7F0:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [r5]
	strb r0, [r5, #1]
	add r5, r5, #2
	bne _022FA7F0
	ldr r0, _022FA8AC ; =ov00_02318490
	mov ip, #0
	ldr r0, [r0]
	add r1, sp, #0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov lr, r0, asr #8
	mov r2, r0, lsl #8
	add r0, r4, #0x1a4
	mov r3, #0x200
	mov r5, #1
	and lr, lr, #0xff
	and r2, r2, #0xff00
	orr lr, lr, r2
	add r0, r0, #0x400
	add r1, r1, #5
	mov r2, #0x2d
	strb ip, [sp, #0x2b]
	strh r3, [sp, #0x2c]
	strh lr, [sp, #0x2e]
	strb r5, [sp, #0x30]
	strb ip, [sp, #0x31]
	bl MD5Update_Ghi
	add r1, sp, #0
	add r0, r4, #0x1fc
	add r0, r0, #0x400
	add r1, r1, #5
	mov r2, #0x2d
	bl Sha1Input_Ghi
	add r1, sp, #0
	add r0, r6, #0x54
	mov r2, #0x32
	bl GhiAppendDataToBuffer
	cmp r0, #0
	moveq r0, #2
	movne r0, r5
	add sp, sp, #0x34
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022FA8A8: .word 0x00000704
_022FA8AC: .word ov00_02318490
	arm_func_end GhttpEncryptorSslInitFunc

	arm_func_start GhttpEncryptorSslCleanupFunc
GhttpEncryptorSslCleanupFunc: ; 0x022FA8B0
	stmdb sp!, {r4, lr}
	movs r4, r1
	beq _022FA8E0
	ldr r0, [r4]
	cmp r0, #0
	beq _022FA8D4
	bl gsifree
	mov r0, #0
	str r0, [r4]
_022FA8D4:
	mov r0, #0
	str r0, [r4, #8]
	str r0, [r4, #0xc]
_022FA8E0:
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end GhttpEncryptorSslCleanupFunc

	arm_func_start GhttpEncryptorSslEncryptFunc
GhttpEncryptorSslEncryptFunc: ; 0x022FA8E8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x6c
	mov sb, r2
	mov r8, r3
	cmp r1, #0
	ldr r7, [sp, #0x88]
	ldr r6, [sp, #0x8c]
	beq _022FAAE0
	ldr r4, [r1]
	cmp r4, #0
	ldrne r0, [r1, #0xc]
	cmpne r0, #0
	bne _022FA950
	ldr r0, [r6]
	cmp r8, r0
	addgt sp, sp, #0x6c
	movgt r0, #2
	ldmgtia sp!, {r4, r5, r6, r7, r8, sb, pc}
	mov r0, r7
	mov r1, sb
	mov r2, r8
	bl memcpy
	ldr r0, [r6]
	add r0, r0, r8
	str r0, [r6]
	b _022FAAE0
_022FA950:
	mov r0, r8, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp]
	ldr r1, [r6]
	add r0, r8, #5
	cmp r1, r0
	addlt sp, sp, #0x6c
	mov r1, #0
	movlt r0, #2
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, pc}
	mov r0, #0x17
	strb r0, [r7]
	mov r0, #3
	strb r0, [r7, #1]
	add r0, sp, #0x14
	strb r1, [r7, #2]
	add r5, r1, #5
	bl MD5Init_Ghi
	ldr r2, [r4, #0x388]
	add r0, sp, #0x14
	add r1, r4, #0x320
	bl MD5Update_Ghi
	ldr r1, _022FAAEC ; =ov00_0231A824
	add r0, sp, #0x14
	mov r2, #0x30
	bl MD5Update_Ghi
	add r0, sp, #0x14
	add r1, r4, #0x310
	mov r2, #8
	bl MD5Update_Ghi
	ldr r1, _022FAAF0 ; =ov00_0231A858
	add r0, sp, #0x14
	mov r2, #1
	bl MD5Update_Ghi
	add r0, sp, #0x14
	add r1, sp, #0
	mov r2, #2
	bl MD5Update_Ghi
	add r0, sp, #0x14
	mov r1, sb
	mov r2, r8
	bl MD5Update_Ghi
	add r0, sp, #2
	add r1, sp, #0x14
	bl MD5Final_Ghi
	add r0, sp, #0x14
	bl MD5Init_Ghi
	ldr r2, [r4, #0x388]
	add r0, sp, #0x14
	add r1, r4, #0x320
	bl MD5Update_Ghi
	ldr r1, _022FAAF4 ; =ov00_0231A85C
	add r0, sp, #0x14
	mov r2, #0x30
	bl MD5Update_Ghi
	add r0, sp, #0x14
	add r1, sp, #2
	mov r2, #0x10
	bl MD5Update_Ghi
	add r0, sp, #2
	add r1, sp, #0x14
	bl MD5Final_Ghi
	mov r1, sb
	add r0, r4, #0x3a0
	add r2, r7, r5
	mov r3, r8
	bl RC4Encrypt_Gsi
	add r5, r5, r8
	add r0, r4, #0x3a0
	add r1, sp, #2
	add r2, r7, r5
	mov r3, #0x10
	bl RC4Encrypt_Gsi
	add r1, r5, #0x10
	add r0, r7, #3
	sub r1, r1, #5
	mov r2, #2
	bl GhiEncryptorWriteNboLength
	add r0, r5, #0x10
	ldr r1, [r6]
	mov r5, #7
	sub r0, r1, r0
	str r0, [r6]
	mov r0, #0
	mov r2, r0
_022FAAB8:
	add r3, r4, r5
	ldrb r1, [r3, #0x310]
	cmp r1, #0xff
	subeq r5, r5, #1
	streqb r2, [r3, #0x310]
	addne r1, r1, #1
	movne r5, r0
	strneb r1, [r3, #0x310]
	cmp r5, #0
	bge _022FAAB8
_022FAAE0:
	mov r0, #1
	add sp, sp, #0x6c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022FAAEC: .word ov00_0231A824
_022FAAF0: .word ov00_0231A858
_022FAAF4: .word ov00_0231A85C
	arm_func_end GhttpEncryptorSslEncryptFunc

	arm_func_start GhttpEncryptorSslDecryptFunc
GhttpEncryptorSslDecryptFunc: ; 0x022FAAF8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x28
	movs fp, r1
	mov sb, r0
	ldr r0, [sp, #0x50]
	ldrne r1, [fp]
	mov r5, #0
	mov r8, r2
	mov r7, r3
	mov r6, r5
	str r0, [sp, #0x50]
	ldr sl, [sp, #0x54]
	cmpne r1, #0
	bne _022FAB5C
	ldr r2, [r7]
	ldr r0, [sp, #0x50]
	mov r1, r8
	bl memcpy
	ldr r1, [r7]
	mov r0, #0
	str r1, [sl]
	str r0, [r7]
	add sp, sp, #0x28
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FAB5C:
	addeq sp, sp, #0x28
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r7]
	cmp r0, #0
	ble _022FAD04
	add r4, r1, #0xa2
_022FAB78:
	mov r0, #0
	strh r0, [sp]
	ldr r0, [r7]
	sub r0, r0, r5
	cmp r0, #5
	blo _022FAD04
	add r1, r8, r5
	ldrb r3, [r1, #3]
	ldrb r2, [r1, #4]
	add r0, sp, #0
	strb r2, [r0, #1]
	strb r3, [r0]
	ldrh r3, [sp]
	mov r0, r3, asr #8
	and r2, r0, #0xff
	mov r0, r3, lsl #8
	and r0, r0, #0xff00
	orr r0, r2, r0
	strh r0, [sp]
	ldrh r3, [sp]
	ldr r0, [r7]
	add r2, r5, r3
	add r2, r2, #5
	cmp r0, r2
	blt _022FAD04
	ldr r0, [sb, #0x19c]
	cmp r0, #0
	beq _022FAC14
	ldr r2, [sl]
	sub r2, r2, r6
	cmp r2, r3
	bge _022FAC14
	str r5, [r7]
	cmp r6, #0
	movgt r0, #1
	add sp, sp, #0x28
	str r6, [sl]
	movle r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FAC14:
	ldrb r1, [r1]
	sub r1, r1, #0x14
	cmp r1, #3
	addls pc, pc, r1, lsl #2
	b _022FACE4
_022FAC28: ; jump table
	b _022FACCC ; case 0
	b _022FACDC ; case 1
	b _022FAC38 ; case 2
	b _022FAC88 ; case 3
_022FAC38:
	cmp r0, #0
	add r5, r5, #5
	beq _022FAC54
	add r1, r8, r5
	add r0, r4, #0x400
	mov r2, r1
	bl RC4Encrypt_Gsi
_022FAC54:
	ldrh r3, [sp]
	mov r0, sb
	add r1, sp, #4
	add r2, r8, r5
	bl GhiInitReadOnlyBuffer
	mov r0, sb
	mov r1, fp
	add r2, sp, #4
	bl GhttpEncryptorProcessSslHandshake
	cmp r0, #1
	beq _022FACF0
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FAC88:
	cmp r0, #0
	add r5, r5, #5
	beq _022FACA4
	add r1, r8, r5
	add r0, r4, #0x400
	mov r2, r1
	bl RC4Encrypt_Gsi
_022FACA4:
	ldrh r2, [sp]
	ldr r0, [sp, #0x50]
	add r1, r8, r5
	add r0, r0, r6
	sub r2, r2, #0x10
	bl memcpy
	ldrh r0, [sp]
	sub r0, r0, #0x10
	add r6, r6, r0
	b _022FACF0
_022FACCC:
	mov r0, #1
	str r0, [sb, #0x19c]
	add r5, r5, #5
	b _022FACF0
_022FACDC:
	add r5, r5, #5
	b _022FACF0
_022FACE4:
	add sp, sp, #0x28
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FACF0:
	ldrh r1, [sp]
	ldr r0, [r7]
	add r5, r5, r1
	cmp r5, r0
	blt _022FAB78
_022FAD04:
	str r5, [r7]
	str r6, [sl]
	ldr r0, [r7]
	cmp r0, #0
	movlt r0, #3
	movge r0, #1
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GhttpEncryptorSslDecryptFunc

	arm_func_start GhiCertificateChainIsValid
GhiCertificateChainIsValid: ; 0x022FAD24
	mov r0, #1
	bx lr
	arm_func_end GhiCertificateChainIsValid

	arm_func_start GhttpEncryptorProcessSslHandshake
GhttpEncryptorProcessSslHandshake: ; 0x022FAD2C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x50
	mov r4, r2
	ldr r2, [r4, #0x10]
	ldr r3, [r4, #0xc]
	mov r5, r0
	mov r0, r2
	str r2, [sp]
	cmp r0, r3
	ldr r7, [r1]
	bge _022FBCF8
_022FAD58:
	mov r3, #0
	add r1, sp, #5
	mov r0, r4
	mov r2, #1
	strb r3, [sp, #5]
	bl GhiReadDataFromBufferFixed
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrsb r0, [sp, #5]
	cmp r0, #2
	bne _022FAF0C
	mov r0, #0
	str r0, [sp, #0x28]
	str r0, [sp, #0x24]
	strb r0, [sp, #4]
	ldr r0, [r7]
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r1, sp, #0x28
	mov r0, r4
	mov r2, #3
	bl GhiEncryptorReadNboLength
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0xc]
	ldr r0, [r4, #0x10]
	ldr r2, [sp, #0x28]
	sub r1, r1, r0
	cmp r2, r1
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r1, r7, #0x264
	add r3, r0, #2
	mov r0, r4
	add r1, r1, #0x400
	mov r2, #0x20
	str r3, [r4, #0x10]
	bl GhiReadDataFromBufferFixed
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r1, sp, #4
	mov r0, r4
	mov r2, #1
	bl GhiReadDataFromBufferFixed
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrsb r2, [sp, #4]
	mov r0, r4
	add r1, r7, #4
	bl GhiReadDataFromBufferFixed
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrsb r3, [sp, #4]
	add r1, sp, #0x24
	mov r0, r4
	mov r2, #2
	str r3, [r7]
	bl GhiEncryptorReadNboLength
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r6, [sp, #0x24]
	add r3, r7, #0x100
	add r1, sp, #4
	mov r0, r4
	mov r2, #1
	strh r6, [r3, #4]
	bl GhiReadDataFromBufferFixed
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrsb r0, [sp, #4]
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	ldr r0, [sp]
	ldr r3, [r4, #4]
	sub r6, r1, r0
	ldr r1, [sp]
	add r0, r7, #0x1a4
	mov r2, r6
	add r0, r0, #0x400
	add r1, r3, r1
	bl MD5Update_Ghi
	add r0, r7, #0x1fc
	ldr r3, [r4, #4]
	ldr r1, [sp]
	mov r2, r6
	add r0, r0, #0x400
	add r1, r3, r1
	bl Sha1Input_Ghi
	b _022FBCE4
_022FAF0C:
	cmp r0, #0xb
	bne _022FB6A0
	mov r8, #0
	add r1, sp, #0x20
	mov r0, r4
	mov r2, #3
	str r8, [sp, #0x20]
	str r8, [sp, #0x1c]
	bl GhiEncryptorReadNboLength
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r1, sp, #0x1c
	mov r0, r4
	mov r2, #3
	bl GhiEncryptorReadNboLength
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [sp, #0x1c]
	ldr r1, [sp, #0x20]
	add r0, r2, #3
	cmp r1, r0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	ldr r0, [r4, #0xc]
	add sb, r1, r2
	sub r0, r0, r1
	cmp r2, r0
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r1, sb
	bge _022FB630
	add r6, sp, #0x14
_022FAFA8:
	mov r0, #0
	str r0, [sp, #0x18]
	mov r0, r4
	add r1, sp, #0x18
	mov r2, #3
	bl GhiEncryptorReadNboLength
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr fp, [r4, #0x10]
	ldr r0, [r4, #0xc]
	ldr r1, [sp, #0x18]
	sub r0, r0, fp
	cmp r1, r0
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, _022FBD10 ; =0x0000FFFF
	cmp r1, r0
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r8, r8, #1
	cmp r8, #1
	bne _022FB61C
	mov r0, #0
	str r0, [sp, #0x14]
	mov r0, r4
	mov r1, r6
	bl GhiEncryptorParseAsn1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r4
	mov r1, r6
	bl GhiEncryptorParseAsn1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	ldr r0, [r4, #0xc]
	sub r0, r0, r1
	cmp r0, #5
	addlt sp, sp, #0x50
	movlt r0, #3
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #0xa0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #3
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #2
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #1
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	add r1, r0, #1
	add r0, r1, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #2
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #0x10]
	mov r0, r2
	add r1, r0, #1
	str r1, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb sl, [r0, r2]
	add r0, r1, sl
	cmp r0, sb
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r4
	add r1, r1, sl
	str r1, [r4, #0x10]
	mov r1, r6
	bl GhiEncryptorParseAsn1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #0x10]
	ldr r1, [sp, #0x14]
	mov r0, r4
	add r1, r2, r1
	str r1, [r4, #0x10]
	mov r1, r6
	bl GhiEncryptorParseAsn1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #0x10]
	ldr r1, [sp, #0x14]
	mov r0, r4
	add r1, r2, r1
	str r1, [r4, #0x10]
	mov r1, r6
	bl GhiEncryptorParseAsn1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #0x10]
	ldr r1, [sp, #0x14]
	mov r0, r4
	add r1, r2, r1
	str r1, [r4, #0x10]
	mov r1, r6
	bl GhiEncryptorParseAsn1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #0x10]
	ldr r1, [sp, #0x14]
	mov r0, r4
	add r1, r2, r1
	str r1, [r4, #0x10]
	mov r1, r6
	bl GhiEncryptorParseAsn1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r4
	mov r1, r6
	bl GhiEncryptorParseAsn1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #0x14]
	cmp r0, #0xd
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #6
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r2, [r4, #4]
	ldrb r0, [r2, r1]
	cmp r0, #9
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	ldr r1, _022FBD14 ; =ov00_02318484
	add r0, r2, r0
	mov r2, #9
	bl memcmp
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	add r1, r0, #9
	add r0, r1, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #5
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	sub r0, sb, r1
	cmp r0, #2
	addlt sp, sp, #0x50
	movlt r0, #3
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #3
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #0x81
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	sub r0, sb, r0
	cmp sl, r0
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	add r1, r0, #1
	add r0, r1, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrb r0, [r0, r1]
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r4
	mov r1, r6
	bl GhiEncryptorParseAsn1Sequence
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #0x10]
	mov r0, r2
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r1, [r4, #4]
	ldrsb r0, [r1, r2]
	cmp r0, #2
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	ldrsb r1, [r1, r0]
	and r1, r1, #0x80
	cmp r1, #0x80
	mov r1, r0
	add r1, r1, #1
	bne _022FB488
	str r1, [r4, #0x10]
	ldr r1, [r4, #4]
	ldrsb r0, [r1, r0]
	and r0, r0, #0x7f
	cmp r0, #4
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #0
	sub r0, r0, #1
	mov sl, #0
	ble _022FB494
_022FB45C:
	ldr r2, [r4, #0x10]
	cmp r0, #0
	mov r1, r2
	add r1, r1, #1
	str r1, [r4, #0x10]
	ldr r1, [r4, #4]
	sub r0, r0, #1
	ldrb r1, [r1, r2]
	orr sl, r1, sl, lsl #8
	bgt _022FB45C
	b _022FB494
_022FB488:
	str r1, [r4, #0x10]
	ldr r1, [r4, #4]
	ldrb sl, [r1, r0]
_022FB494:
	ldr r1, [r4, #0x10]
	add r0, r1, sl
	cmp r0, sb
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r1
	add r0, r0, #1
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	ldrsb r0, [r0, r1]
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	sub r2, sl, #1
	cmp r2, #0x800
	addhi sp, sp, #0x50
	movhi r0, #3
	ldmhiia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r2, lsr #2
	str r0, [r7, #0x108]
	ldr r3, [r4, #4]
	ldr r1, [r4, #0x10]
	add r0, r7, #0x108
	add r1, r3, r1
	bl GsLargeIntSetFromMemoryStream
	ldr r1, [r4, #0x10]
	sub r0, sl, #1
	add r2, r1, r0
	add r0, r2, #1
	str r0, [r4, #0x10]
	ldr r1, [r4, #4]
	ldrsb r0, [r1, r2]
	cmp r0, #2
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	ldrsb r1, [r1, r0]
	and r1, r1, #0x80
	cmp r1, #0x80
	mov r1, r0
	add r1, r1, #1
	bne _022FB5A4
	str r1, [r4, #0x10]
	ldr r1, [r4, #4]
	ldrsb r0, [r1, r0]
	and r0, r0, #0x7f
	cmp r0, #4
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #0
	sub r0, r0, #1
	mov sl, #0
	ble _022FB5B0
_022FB578:
	ldr r2, [r4, #0x10]
	cmp r0, #0
	mov r1, r2
	add r1, r1, #1
	str r1, [r4, #0x10]
	ldr r1, [r4, #4]
	sub r0, r0, #1
	ldrb r1, [r1, r2]
	orr sl, r1, sl, lsl #8
	bgt _022FB578
	b _022FB5B0
_022FB5A4:
	str r1, [r4, #0x10]
	ldr r1, [r4, #4]
	ldrb sl, [r1, r0]
_022FB5B0:
	ldr r0, [r4, #0x10]
	add r0, r0, sl
	cmp r0, sb
	addgt sp, sp, #0x50
	movgt r0, #3
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp sl, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp sl, #0x800
	addhi sp, sp, #0x50
	movhi r0, #3
	ldmhiia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	sub r0, sl, #1
	mov r0, r0, lsr #2
	add r0, r0, #1
	str r0, [r7, #0x20c]
	add r0, r7, #0x20c
	ldr r3, [r4, #4]
	ldr r1, [r4, #0x10]
	mov r2, sl
	add r1, r3, r1
	bl GsLargeIntSetFromMemoryStream
	ldr r0, [r4, #0x10]
	add r0, r0, sl
	str r0, [r4, #0x10]
_022FB61C:
	ldr r0, [sp, #0x18]
	add r1, fp, r0
	str r1, [r4, #0x10]
	cmp r1, sb
	blt _022FAFA8
_022FB630:
	cmp r1, sb
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r7
	bl GhiCertificateChainIsValid
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x10]
	ldr r0, [sp]
	ldr r3, [r4, #4]
	sub r6, r1, r0
	ldr r1, [sp]
	add r0, r7, #0x1a4
	mov r2, r6
	add r0, r0, #0x400
	add r1, r3, r1
	bl MD5Update_Ghi
	add r0, r7, #0x1fc
	ldr r3, [r4, #4]
	ldr r1, [sp]
	mov r2, r6
	add r0, r0, #0x400
	add r1, r3, r1
	bl Sha1Input_Ghi
	b _022FBCE4
_022FB6A0:
	cmp r0, #0xe
	bne _022FBCC8
	mov r3, #0
	add r1, sp, #8
	mov r0, r4
	mov r2, #3
	str r3, [sp, #8]
	bl GhiEncryptorReadNboLength
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #8]
	cmp r0, #0
	addne sp, sp, #0x50
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r4, #4]
	ldr r1, [sp]
	ldr r3, [r4, #0x10]
	add r1, r2, r1
	ldr r2, [sp]
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	sub r2, r3, r2
	bl MD5Update_Ghi
	add r0, r7, #0x1fc
	ldr r2, [r4, #4]
	ldr r1, [sp]
	ldr r3, [r4, #0x10]
	add r1, r2, r1
	ldr r2, [sp]
	add r0, r0, #0x400
	sub r2, r3, r2
	bl Sha1Input_Ghi
	ldr r0, [r7, #0x108]
	mov r0, r0, lsl #2
	add r2, r0, #9
	str r2, [sp, #8]
	ldr r1, [r5, #0x5c]
	ldr r0, [r5, #0x60]
	sub r0, r1, r0
	cmp r0, r2
	bge _022FB784
_022FB750:
	ldr r1, [r5, #0x68]
	add r0, r5, #0x54
	bl GhiResizeBuffer
	cmp r0, #0
	addeq sp, sp, #0x50
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [r5, #0x5c]
	ldr r1, [r5, #0x60]
	ldr r0, [sp, #8]
	sub r1, r2, r1
	cmp r1, r0
	blt _022FB750
_022FB784:
	mov r0, #3
	strb r0, [r7, #0x6a4]
	mov r0, #0
	strb r0, [r7, #0x6a5]
	mov sb, #2
	mov r8, r0
	mov r6, #0x100
_022FB7A0:
	bl current_time_gsi
	bl Util_RandSeed
	mov r0, r8
	mov r1, r6
	bl Util_RandInt
	add r1, r7, sb
	add sb, sb, #1
	strb r0, [r1, #0x6a4]
	cmp sb, #0x30
	blt _022FB7A0
	ldr r1, [r5, #0x60]
	ldr r2, [r5, #0x58]
	add r0, r1, #9
	str r0, [r5, #0x60]
	mov r0, #0x16
	strb r0, [r2, r1]
	add r6, r2, r1
	mov r0, #3
	strb r0, [r6, #1]
	mov r0, #0
	strb r0, [r6, #2]
	ldr r1, [r7, #0x108]
	add r0, r6, #3
	mov r1, r1, lsl #2
	add r1, r1, #4
	mov r2, #2
	bl GhiEncryptorWriteNboLength
	mov r0, #0x10
	strb r0, [r6, #5]
	ldr r1, [r7, #0x108]
	add r0, r6, #6
	mov r1, r1, lsl #2
	mov r2, #3
	bl GhiEncryptorWriteNboLength
	add r0, r7, #0x2a4
	add r1, r0, #0x400
	ldr r8, [r5, #0x58]
	ldr r3, [r5, #0x60]
	add r0, r7, #0x108
	mov r2, #0x30
	add r3, r8, r3
	bl GsCryptRsaEncryptBuffer
	add r0, r7, #0x1a4
	ldr r2, [r5, #0x60]
	ldr r1, [r7, #0x108]
	add r0, r0, #0x400
	add r1, r2, r1, lsl #2
	str r1, [r5, #0x60]
	ldr r2, [r7, #0x108]
	add r1, r6, #5
	mov r2, r2, lsl #2
	add r2, r2, #4
	bl MD5Update_Ghi
	ldr r2, [r7, #0x108]
	add r0, r7, #0x1fc
	mov r2, r2, lsl #2
	add r1, r6, #5
	add r0, r0, #0x400
	add r2, r2, #4
	bl Sha1Input_Ghi
	ldr r2, [r5, #0x58]
	ldr r1, [r5, #0x60]
	mov r0, #0x14
	strb r0, [r2, r1]
	add r1, r2, r1
	mov r0, #3
	strb r0, [r1, #1]
	mov r0, #0
	strb r0, [r1, #2]
	strb r0, [r1, #3]
	mov r2, #1
	strb r2, [r1, #4]
	ldr r0, [r5, #0x60]
	add r1, r0, #5
	add r0, r1, #1
	str r0, [r5, #0x60]
	ldr r0, [r5, #0x58]
	strb r2, [r0, r1]
	mov r0, r7
	bl GhttpEncryptorGenerateEncryptionKeys
	ldr r2, [r5, #0x58]
	ldr r1, [r5, #0x60]
	mov r0, #0x16
	strb r0, [r2, r1]
	add r6, r2, r1
	mov r2, #3
	strb r2, [r6, #1]
	mov r0, #0
	strb r0, [r6, #2]
	strb r0, [r6, #3]
	mov r0, #0x38
	strb r0, [r6, #4]
	ldr r0, [r5, #0x60]
	mov r3, #0x14
	add r8, r0, #5
	add r0, r8, #1
	str r0, [r5, #0x60]
	ldr r0, [r5, #0x58]
	mov r1, #0x24
	strb r3, [r0, r8]
	ldr r3, [r5, #0x58]
	ldr r0, [r5, #0x60]
	add r0, r3, r0
	bl GhiEncryptorWriteNboLength
	ldr r1, [r5, #0x60]
	add r0, r7, #0x1a4
	add r3, r1, #3
	ldr r1, _022FBD18 ; =ov00_0231A890
	add r0, r0, #0x400
	mov r2, #4
	str r3, [r5, #0x60]
	bl MD5Update_Ghi
	add r0, r7, #0x1a4
	add r1, r7, #0x2d4
	add r0, r0, #0x400
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update_Ghi
	add r0, r7, #0x1a4
	ldr r1, _022FBD1C ; =ov00_0231A824
	add r0, r0, #0x400
	mov r2, #0x30
	bl MD5Update_Ghi
	add r1, r7, #0x1a4
	add r0, sp, #0x40
	add r1, r1, #0x400
	bl MD5Final_Ghi
	add r0, r7, #0x1fc
	ldr r1, _022FBD18 ; =ov00_0231A890
	add r0, r0, #0x400
	mov r2, #4
	bl Sha1Input_Ghi
	add r0, r7, #0x1fc
	add r1, r7, #0x2d4
	add r0, r0, #0x400
	add r1, r1, #0x400
	mov r2, #0x30
	bl Sha1Input_Ghi
	add r0, r7, #0x1fc
	ldr r1, _022FBD1C ; =ov00_0231A824
	add r0, r0, #0x400
	mov r2, #0x28
	bl Sha1Input_Ghi
	add r0, r7, #0x1fc
	add r0, r0, #0x400
	add r1, sp, #0x2c
	bl Sha1Result_Gsi
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	bl MD5Init_Ghi
	add r0, r7, #0x1a4
	add r1, r7, #0x2d4
	add r0, r0, #0x400
	add r1, r1, #0x400
	mov r2, #0x30
	bl MD5Update_Ghi
	add r0, r7, #0x1a4
	ldr r1, _022FBD20 ; =ov00_0231A85C
	add r0, r0, #0x400
	mov r2, #0x30
	bl MD5Update_Ghi
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, sp, #0x40
	mov r2, #0x10
	bl MD5Update_Ghi
	add r1, r7, #0x1a4
	add r0, sp, #0x40
	add r1, r1, #0x400
	bl MD5Final_Ghi
	add r0, r7, #0x1fc
	add r0, r0, #0x400
	bl Sha1Reset_Gsi
	add r0, r7, #0x1fc
	add r1, r7, #0x2d4
	add r0, r0, #0x400
	add r1, r1, #0x400
	mov r2, #0x30
	bl Sha1Input_Ghi
	add r0, r7, #0x1fc
	ldr r1, _022FBD20 ; =ov00_0231A85C
	add r0, r0, #0x400
	mov r2, #0x28
	bl Sha1Input_Ghi
	add r0, r7, #0x1fc
	add r0, r0, #0x400
	add r1, sp, #0x2c
	mov r2, #0x14
	bl Sha1Input_Ghi
	add r0, r7, #0x1fc
	add r0, r0, #0x400
	add r1, sp, #0x2c
	bl Sha1Result_Gsi
	ldr r1, [r5, #0x58]
	ldr r0, [r5, #0x60]
	add r3, sp, #0x40
	add r8, r1, r0
	mov r2, #8
_022FBAB8:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [r8]
	strb r0, [r8, #1]
	add r8, r8, #2
	bne _022FBAB8
	ldr r0, [r5, #0x60]
	add r3, sp, #0x2c
	add r1, r0, #0x10
	str r1, [r5, #0x60]
	ldr r0, [r5, #0x58]
	mov r2, #0xa
	arm_func_end GhttpEncryptorProcessSslHandshake

	arm_func_start ov00_022FBAF0
ov00_022FBAF0: ; 0x022FBAF0
	add r8, r0, r1
_022FBAF4:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [r8]
	strb r0, [r8, #1]
	add r8, r8, #2
	bne _022FBAF4
	ldr r1, [r5, #0x60]
	add r0, r7, #0x1a4
	add r1, r1, #0x14
	add r0, r0, #0x400
	str r1, [r5, #0x60]
	bl MD5Init_Ghi
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, r7, #0x320
	mov r2, #0x10
	bl MD5Update_Ghi
	add r0, r7, #0x1a4
	ldr r1, _022FBD1C ; =ov00_0231A824
	add r0, r0, #0x400
	mov r2, #0x30
	bl MD5Update_Ghi
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, r7, #0x310
	mov r2, #8
	bl MD5Update_Ghi
	mov r0, #0x16
	strb r0, [sp, #0xc]
	mov r0, #0
	strb r0, [sp, #0xd]
	strb r0, [sp, #0x10]
	strb r0, [sp, #0x11]
	mov r0, #0x28
	strb r0, [sp, #0xe]
	mov r0, #0x14
	strb r0, [sp, #0xf]
	mov r0, #0x24
	strb r0, [sp, #0x12]
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, sp, #0xc
	mov r2, #7
	bl MD5Update_Ghi
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, sp, #0x40
	mov r2, #0x10
	bl MD5Update_Ghi
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, sp, #0x2c
	mov r2, #0x14
	bl MD5Update_Ghi
	add r1, r7, #0x1a4
	add r0, sp, #0x40
	add r1, r1, #0x400
	bl MD5Final_Ghi
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	bl MD5Init_Ghi
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, r7, #0x320
	mov r2, #0x10
	bl MD5Update_Ghi
	add r0, r7, #0x1a4
	ldr r1, _022FBD20 ; =ov00_0231A85C
	add r0, r0, #0x400
	mov r2, #0x30
	bl MD5Update_Ghi
	add r0, r7, #0x1a4
	add r0, r0, #0x400
	add r1, sp, #0x40
	mov r2, #0x10
	bl MD5Update_Ghi
	add r1, r7, #0x1a4
	add r0, sp, #0x40
	add r1, r1, #0x400
	bl MD5Final_Ghi
	ldr r1, [r5, #0x58]
	ldr r0, [r5, #0x60]
	add r3, sp, #0x40
	add r8, r1, r0
	mov r2, #8
_022FBC50:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	strb r1, [r8]
	strb r0, [r8, #1]
	add r8, r8, #2
	bne _022FBC50
	ldr r0, [r5, #0x60]
	mov r3, #0
	add r0, r0, #0x10
	str r0, [r5, #0x60]
	strb r3, [r7, #0x310]
	strb r3, [r7, #0x311]
	strb r3, [r7, #0x312]
	strb r3, [r7, #0x313]
	strb r3, [r7, #0x314]
	strb r3, [r7, #0x315]
	strb r3, [r7, #0x316]
	add r0, r7, #0x314
	mov r1, #1
	mov r2, #4
	strb r3, [r7, #0x317]
	bl GhiEncryptorWriteNboLength
	add r1, r6, #5
	add r0, r7, #0x3a0
	mov r2, r1
	mov r3, #0x38
	bl RC4Encrypt_Gsi
	b _022FBCE4
_022FBCC8:
	cmp r0, #0x14
	ldreq r0, [r4, #0xc]
	streq r0, [r4, #0x10]
	beq _022FBCE4
	add sp, sp, #0x50
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FBCE4:
	ldr r0, [r4, #0x10]
	ldr r3, [r4, #0xc]
	str r0, [sp]
	cmp r0, r3
	blt _022FAD58
_022FBCF8:
	ldr r0, [sp]
	cmp r0, r3
	moveq r0, #1
	movne r0, #3
	add sp, sp, #0x50
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022FBD10: .word 0x0000FFFF
_022FBD14: .word ov00_02318484
_022FBD18: .word ov00_0231A890
_022FBD1C: .word ov00_0231A824
_022FBD20: .word ov00_0231A85C
	arm_func_end ov00_022FBAF0

	arm_func_start GhiHandleStatus
GhiHandleStatus: ; 0x022FBD24
	stmdb sp!, {r3, lr}
	ldr lr, [r0, #0x114]
	ldr r3, _022FBDDC ; =0x51EB851F
	mov r1, lr, lsr #0x1f
	smull r2, ip, r3, lr
	add ip, r1, ip, asr #5
	cmp ip, #5
	addls pc, pc, ip, lsl #2
	ldmia sp!, {r3, pc}
_022FBD48: ; jump table
	ldmia sp!, {r3, pc} ; case 0
	b _022FBD60 ; case 1
	b _022FBD60 ; case 2
	b _022FBD60 ; case 3
	b _022FBD64 ; case 4
	b _022FBDD0 ; case 5
_022FBD60:
	ldmia sp!, {r3, pc}
_022FBD64:
	sub r1, lr, #0x91
	sub r1, r1, #0x100
	cmp r1, #9
	addls pc, pc, r1, lsl #2
	b _022FBDC4
_022FBD78: ; jump table
	b _022FBDA0 ; case 0
	b _022FBDC4 ; case 1
	b _022FBDAC ; case 2
	b _022FBDB8 ; case 3
	b _022FBDC4 ; case 4
	b _022FBDC4 ; case 5
	b _022FBDC4 ; case 6
	b _022FBDC4 ; case 7
	b _022FBDC4 ; case 8
	b _022FBDB8 ; case 9
_022FBDA0:
	mov r1, #9
	str r1, [r0, #0x3c]
	ldmia sp!, {r3, pc}
_022FBDAC:
	mov r1, #0xa
	str r1, [r0, #0x3c]
	ldmia sp!, {r3, pc}
_022FBDB8:
	mov r1, #0xb
	str r1, [r0, #0x3c]
	ldmia sp!, {r3, pc}
_022FBDC4:
	mov r1, #8
	str r1, [r0, #0x3c]
	ldmia sp!, {r3, pc}
_022FBDD0:
	mov r1, #0xc
	str r1, [r0, #0x3c]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FBDDC: .word 0x51EB851F
	arm_func_end GhiHandleStatus

	arm_func_start GhiProcessConnection
GhiProcessConnection: ; 0x022FBDE0
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	ldr r1, [r4, #0x150]
	cmp r1, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	mov r1, #1
	str r1, [r4, #0x150]
	ldr r1, [r4, #0x10]
	cmp r1, #0
	bne _022FBE10
	bl GhiDoSocketInit
_022FBE10:
	ldr r0, [r4, #0x10]
	cmp r0, #1
	bne _022FBE24
	mov r0, r4
	bl GhiDoHostLookup
_022FBE24:
	ldr r0, [r4, #0x10]
	cmp r0, #2
	bne _022FBE38
	mov r0, r4
	bl GhiDoLookupPending
_022FBE38:
	ldr r0, [r4, #0x10]
	cmp r0, #3
	bne _022FBE4C
	mov r0, r4
	bl GhiDoConnecting
_022FBE4C:
	ldr r0, [r4, #0x10]
	cmp r0, #4
	bne _022FBE60
	mov r0, r4
	bl GhiDoSecuringSession
_022FBE60:
	ldr r0, [r4, #0x10]
	cmp r0, #5
	bne _022FBE74
	mov r0, r4
	bl GhiDoSendingRequest
_022FBE74:
	ldr r0, [r4, #0x10]
	cmp r0, #6
	bne _022FBE88
	mov r0, r4
	bl GhiDoPosting
_022FBE88:
	ldr r0, [r4, #0x10]
	cmp r0, #7
	bne _022FBE9C
	mov r0, r4
	bl GhiDoWaiting
_022FBE9C:
	ldr r0, [r4, #0x10]
	cmp r0, #8
	bne _022FBEB0
	mov r0, r4
	bl GhiDoReceivingStatus
_022FBEB0:
	ldr r0, [r4, #0x10]
	cmp r0, #9
	bne _022FBEC4
	mov r0, r4
	bl GhiDoReceivingHeaders
_022FBEC4:
	ldr r0, [r4, #0x10]
	cmp r0, #0xa
	bne _022FBED8
	mov r0, r4
	bl GhiDoReceivingFile
_022FBED8:
	ldr r0, [r4, #0x12c]
	cmp r0, #0
	beq _022FBEEC
	mov r0, r4
	bl GhiRedirectConnection
_022FBEEC:
	ldr r0, [r4, #0x3c]
	ldr r5, [r4, #0x120]
	cmp r0, #0x12
	cmpeq r5, #0
	bne _022FBF14
	ldr r0, [r4, #0x4c]
	bl CanReceiveOnSocket
	cmp r0, #0
	moveq r0, #1
	streq r0, [r4, #0x120]
_022FBF14:
	ldr r0, [r4, #0x120]
	cmp r0, #0
	moveq r0, #0
	streq r0, [r4, #0x150]
	beq _022FBF40
	mov r0, r4
	bl GhiHandleStatus
	mov r0, r4
	bl GhiCallCompletedCallback
	mov r0, r4
	bl GhiFreeConnection
_022FBF40:
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GhiProcessConnection

	arm_func_start ghttpStartup
ghttpStartup: ; 0x022FBF48
	stmdb sp!, {r3, lr}
	bl ghiLock
	ldr r0, _022FBF90 ; =ov00_023289C0
	ldr r1, [r0]
	add r1, r1, #1
	str r1, [r0]
	cmp r1, #1
	bne _022FBF88
	bl ghiCreateLock
	ldr r0, _022FBF94 ; =ov00_0231A7F0
	mov r2, #0xfa
	ldr r1, _022FBF98 ; =ov00_0231A7F4
	mov r3, #0x7d
	str r2, [r0]
	str r3, [r1]
	ldmia sp!, {r3, pc}
_022FBF88:
	bl ghiUnlock
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FBF90: .word ov00_023289C0
_022FBF94: .word ov00_0231A7F0
_022FBF98: .word ov00_0231A7F4
	arm_func_end ghttpStartup

	arm_func_start ghttpCleanup
ghttpCleanup: ; 0x022FBF9C
	stmdb sp!, {r3, lr}
	bl ghiLock
	ldr r0, _022FBFF0 ; =ov00_023289C0
	ldr r1, [r0]
	subs r1, r1, #1
	str r1, [r0]
	bne _022FBFE8
	bl GhiCleanupConnections
	ldr r0, _022FBFF4 ; =ov00_023289AC
	ldr r0, [r0]
	cmp r0, #0
	beq _022FBFDC
	bl gsifree
	ldr r0, _022FBFF4 ; =ov00_023289AC
	mov r1, #0
	str r1, [r0]
_022FBFDC:
	bl ghiUnlock
	bl ghiFreeLock
	ldmia sp!, {r3, pc}
_022FBFE8:
	bl ghiUnlock
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FBFF0: .word ov00_023289C0
_022FBFF4: .word ov00_023289AC
	arm_func_end ghttpCleanup

	arm_func_start GHttpGetExA
GHttpGetExA: ; 0x022FBFF8
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	movs r8, r0
	ldrnesb r0, [r8]
	mov r7, r1
	mov r6, r2
	cmpne r0, #0
	mov r5, r3
	mvneq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	cmp r5, #0
	mvnlt r0, #0
	ldmltia sp!, {r4, r5, r6, r7, r8, pc}
	cmp r6, #0
	beq _022FC03C
	cmp r5, #0
	mvneq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
_022FC03C:
	ldr r0, _022FC1C0 ; =ov00_023289C0
	ldr r0, [r0]
	cmp r0, #0
	bne _022FC050
	bl ghttpStartup
_022FC050:
	bl GhiNewConnection
	movs r4, r0
	mvneq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	mov r1, #0
	mov r0, r8
	str r1, [r4, #0xc]
	bl goastrdup
	str r0, [r4, #0x14]
	cmp r0, #0
	bne _022FC08C
	mov r0, r4
	bl GhiFreeConnection
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022FC08C:
	cmp r7, #0
	ldrnesb r0, [r7]
	cmpne r0, #0
	beq _022FC0C0
	mov r0, r7
	bl goastrdup
	str r0, [r4, #0x2c]
	cmp r0, #0
	bne _022FC0C0
	mov r0, r4
	bl GhiFreeConnection
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022FC0C0:
	ldr r1, [sp, #0x18]
	ldr r0, [sp, #0x20]
	str r1, [r4, #0x160]
	str r0, [r4, #0x34]
	ldr r1, [sp, #0x24]
	ldr r0, [sp, #0x28]
	str r1, [r4, #0x40]
	str r0, [r4, #0x44]
	ldr r1, [sp, #0x2c]
	ldr r0, [sp, #0x1c]
	str r1, [r4, #0x48]
	str r0, [r4, #0x158]
	cmp r6, #0
	movne r0, #1
	moveq r0, #0
	str r0, [r4, #0x108]
	cmp r0, #0
	beq _022FC120
	mov r0, r4
	mov r2, r6
	mov r3, r5
	add r1, r4, #0xe4
	bl GhiInitFixedBuffer
	b _022FC134
_022FC120:
	mov r2, #0x800
	mov r0, r4
	mov r3, r2
	add r1, r4, #0xe4
	bl GhiInitBuffer
_022FC134:
	cmp r0, #0
	bne _022FC14C
	mov r0, r4
	bl GhiFreeConnection
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022FC14C:
	ldr r0, [sp, #0x18]
	cmp r0, #0
	beq _022FC178
	mov r0, r4
	bl GhiPostInitState
	cmp r0, #0
	bne _022FC178
	mov r0, r4
	bl GhiFreeConnection
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022FC178:
	ldr r0, [sp, #0x20]
	cmp r0, #0
	beq _022FC1B8
	mov r0, r4
	bl GhiProcessConnection
	cmp r0, #0
	bne _022FC1B0
	mov r5, #0xa
_022FC198:
	mov r0, r5
	bl msleep
	mov r0, r4
	bl GhiProcessConnection
	cmp r0, #0
	beq _022FC198
_022FC1B0:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022FC1B8:
	ldr r0, [r4, #4]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022FC1C0: .word ov00_023289C0
	arm_func_end GHttpGetExA

	arm_func_start ghttpThink
ghttpThink: ; 0x022FC1C4
	ldr ip, _022FC1D0 ; =GhiEnumConnections
	ldr r0, _022FC1D4 ; =GhiProcessConnection
	bx ip
	.align 2, 0
_022FC1D0: .word GhiEnumConnections
_022FC1D4: .word GhiProcessConnection
	arm_func_end ghttpThink

	arm_func_start ghttpCancelRequest
ghttpCancelRequest: ; 0x022FC1D8
	stmdb sp!, {r3, lr}
	bl GhiRequestToConnection
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl GhiFreeConnection
	ldmia sp!, {r3, pc}
	arm_func_end ghttpCancelRequest

	arm_func_start GhiIsPostAutoFree
GhiIsPostAutoFree: ; 0x022FC1F0
	ldr r0, [r0, #0x18]
	bx lr
	arm_func_end GhiIsPostAutoFree

	arm_func_start ghiFreePost
ghiFreePost: ; 0x022FC1F8
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4]
	bl ArrayFree_Gsi
	mov r0, r4
	bl gsifree
	ldmia sp!, {r4, pc}
	arm_func_end ghiFreePost

	arm_func_start GhiPostGetContentType
GhiPostGetContentType: ; 0x022FC214
	ldr r1, [r0, #0x160]
	cmp r1, #0
	ldreq r0, _022FC258 ; =ov00_0231A8DC
	bxeq lr
	ldr r0, [r1, #0x14]
	cmp r0, #0
	ldrne r0, _022FC25C ; =ov00_0231A8E0
	bxne lr
	ldr r0, [r1, #0xc]
	cmp r0, #0
	ldrne r0, _022FC260 ; =ov00_0231A8F4
	bxne lr
	ldr r0, [r1, #0x10]
	cmp r0, #0
	ldrne r0, _022FC264 ; =ov00_0231A938
	ldreq r0, _022FC268 ; =ov00_0231A944
	bx lr
	.align 2, 0
_022FC258: .word ov00_0231A8DC
_022FC25C: .word ov00_0231A8E0
_022FC260: .word ov00_0231A8F4
_022FC264: .word ov00_0231A938
_022FC268: .word ov00_0231A944
	arm_func_end GhiPostGetContentType

	arm_func_start GhiPostGetNoFilesContentLength
GhiPostGetNoFilesContentLength: ; 0x022FC26C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r5, [r0, #0x160]
	mov r8, #0
	ldr r0, [r5]
	bl ArrayLength
	movs r7, r0
	moveq r0, r8
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	cmp r7, #0
	mov r6, r8
	ble _022FC2F8
_022FC298:
	ldr r0, [r5]
	mov r1, r6
	bl ArrayNth_Gsi
	mov r4, r0
	ldr r0, [r4]
	cmp r0, #0
	bne _022FC2D8
	ldr r0, [r4, #4]
	bl strlen
	ldr r1, [r4, #0xc]
	add r2, r8, r0
	ldr r0, [r4, #0x14]
	add r1, r2, r1
	add r0, r1, r0, lsl #1
	add r8, r0, #1
	b _022FC2EC
_022FC2D8:
	cmp r0, #3
	bne _022FC2EC
	ldr r0, [r4, #8]
	bl GsXmlWriterGetDataLength
	add r8, r8, r0
_022FC2EC:
	add r6, r6, #1
	cmp r6, r7
	blt _022FC298
_022FC2F8:
	sub r0, r7, #1
	add r0, r8, r0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end GhiPostGetNoFilesContentLength

	arm_func_start GhiPostGetHasFilesContentLength
GhiPostGetHasFilesContentLength: ; 0x022FC304
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc
	ldr r1, _022FC60C ; =ov00_023289C4
	str r0, [sp]
	ldr r2, [r1, #0x10]
	ldr r5, [r0, #0x160]
	cmp r2, #0
	mov r8, #0
	bne _022FC37C
	ldr r0, [r5, #0x14]
	cmp r0, #0
	beq _022FC34C
	mov r0, #0xc
	str r0, [r1, #0x10]
	str r0, [r1, #0xc]
	str r0, [r1, #8]
	stmia r1, {r0, r8}
	b _022FC37C
_022FC34C:
	ldr r0, _022FC610 ; =ov00_0231A968
	bl strlen
	ldr r1, _022FC60C ; =ov00_023289C4
	add r2, r0, #0x2f
	str r0, [r1, #0x10]
	str r2, [r1, #0xc]
	add r2, r0, #0x4c
	str r2, [r1, #8]
	mov r2, r8
	str r2, [r1]
	add r0, r0, #4
	str r0, [r1, #4]
_022FC37C:
	ldr r0, [r5]
	bl ArrayLength
	str r0, [sp, #8]
	cmp r0, #0
	mov r7, #0
	ble _022FC5F8
	ldr r4, _022FC60C ; =ov00_023289C4
_022FC398:
	ldr r0, [r5]
	mov r1, r7
	bl ArrayNth_Gsi
	mov r6, r0
	ldr r0, [r6]
	cmp r0, #0
	bne _022FC3D4
	ldr r1, [r4, #0xc]
	ldr r0, [r6, #4]
	add r8, r8, r1
	bl strlen
	ldr r1, [r6, #0xc]
	add r0, r8, r0
	add r8, r0, r1
	b _022FC5E8
_022FC3D4:
	cmp r0, #1
	bne _022FC490
	ldr r1, [r4, #8]
	ldr r0, [r6, #4]
	add r8, r8, r1
	bl strlen
	add r8, r8, r0
	ldr r0, [r6, #0x10]
	bl strlen
	add r8, r8, r0
	ldr r0, [sp]
	mov r1, r7
	ldr r0, [r0, #0x164]
	bl ArrayNth_Gsi
	ldr sb, [r0, #0xc]
	ldr sl, [r5, #0x14]
	add r8, r8, sb
	cmp sl, #0
	bne _022FC42C
	ldr r0, [r6, #0xc]
	bl strlen
	add r8, r8, r0
_022FC42C:
	cmp sl, #0
	beq _022FC5E8
	ldr r0, [r6, #4]
	bl strlen
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	addne r8, r8, r0
	ldr r0, [r6, #0x10]
	bl strlen
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	mov r1, sb, lsr #0x1f
	addne r8, r8, r0
	rsb r0, r1, sb, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	addne r8, r8, r0
	b _022FC5E8
_022FC490:
	cmp r0, #2
	bne _022FC544
	ldr r0, [r6, #4]
	ldr r1, [r4, #8]
	str r0, [sp, #4]
	add r8, r8, r1
	bl strlen
	ldr sl, [r6, #0x14]
	add r8, r8, r0
	mov r0, sl
	bl strlen
	ldr sb, [r5, #0x14]
	ldr fp, [r6, #0xc]
	add r0, r8, r0
	add r8, r0, fp
	cmp sb, #0
	bne _022FC4E0
	ldr r0, [r6, #0x10]
	bl strlen
	add r8, r8, r0
_022FC4E0:
	cmp sb, #0
	beq _022FC5E8
	ldr r0, [sp, #4]
	bl strlen
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	addne r8, r8, r0
	mov r0, sl
	bl strlen
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	mov r1, fp, lsr #0x1f
	addne r8, r8, r0
	rsb r0, r1, fp, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	addne r8, r8, r0
	b _022FC5E8
_022FC544:
	cmp r0, #3
	bne _022FC5DC
	ldr r1, [r4]
	ldr r0, [r6, #8]
	add r8, r8, r1
	bl GsXmlWriterGetDataLength
	add r8, r8, r0
	ldr r0, [r6, #8]
	bl GsXmlWriterGetDataLength
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	addne r8, r8, r0
	ldr r0, _022FC614 ; =ov00_0231A990
	bl strlen
	add r8, r8, r0
	ldr r0, _022FC614 ; =ov00_0231A990
	bl strlen
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	addne r8, r8, r0
	ldr r0, _022FC618 ; =ov00_0231A998
	bl strlen
	add r8, r8, r0
	ldr r0, _022FC618 ; =ov00_0231A998
	bl strlen
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r0, r0, #4
	cmp r0, #4
	addne r8, r8, r0
	b _022FC5E8
_022FC5DC:
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FC5E8:
	ldr r0, [sp, #8]
	add r7, r7, #1
	cmp r7, r0
	blt _022FC398
_022FC5F8:
	ldr r0, _022FC60C ; =ov00_023289C4
	ldr r0, [r0, #4]
	add r0, r8, r0
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022FC60C: .word ov00_023289C4
_022FC610: .word ov00_0231A968
_022FC614: .word ov00_0231A990
_022FC618: .word ov00_0231A998
	arm_func_end GhiPostGetHasFilesContentLength

	arm_func_start GhiPostGetContentLength
GhiPostGetContentLength: ; 0x022FC61C
	stmdb sp!, {r3, lr}
	ldr r1, [r0, #0x160]
	cmp r1, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r1, [r1, #0xc]
	cmp r1, #0
	beq _022FC644
	bl GhiPostGetHasFilesContentLength
	ldmia sp!, {r3, pc}
_022FC644:
	bl GhiPostGetNoFilesContentLength
	ldmia sp!, {r3, pc}
	arm_func_end GhiPostGetContentLength

	arm_func_start GhiPostStateInit
GhiPostStateInit: ; 0x022FC64C
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r1, [r4]
	mvn r0, #0
	ldr r1, [r1]
	str r0, [r4, #4]
	cmp r1, #0
	beq _022FC6D4
	cmp r1, #1
	bne _022FC6C4
	ldr r0, [r4, #8]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	mov r1, #0
	mov r2, #2
	bl fseek
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r4, pc}
	ldr r0, [r4, #8]
	bl ftell
	mvn r1, #0
	str r0, [r4, #0xc]
	cmp r0, r1
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #8]
	bl rewind
	b _022FC6D4
_022FC6C4:
	cmp r1, #2
	cmpne r1, #3
	movne r0, #0
	ldmneia sp!, {r4, pc}
_022FC6D4:
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end GhiPostStateInit

	arm_func_start GhiPostStateCleanup
GhiPostStateCleanup: ; 0x022FC6DC
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4]
	ldr r0, [r0]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r0, #1
	ldmneia sp!, {r4, pc}
	ldr r0, [r4, #8]
	cmp r0, #0
	beq _022FC70C
	bl fclose
_022FC70C:
	mov r0, #0
	str r0, [r4, #8]
	ldmia sp!, {r4, pc}
	arm_func_end GhiPostStateCleanup

	arm_func_start GhiPostInitState
GhiPostInitState: ; 0x022FC718
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x10
	mov r4, r0
	ldr r0, [r4, #0x160]
	cmp r0, #0
	addeq sp, sp, #0x10
	mov r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	str r0, [r4, #0x168]
	str r0, [r4, #0x16c]
	str r0, [r4, #0x170]
	str r0, [r4, #0x180]
	ldr r0, [r4, #0x160]
	ldr r0, [r0, #4]
	str r0, [r4, #0x174]
	ldr r0, [r4, #0x160]
	ldr r0, [r0, #8]
	str r0, [r4, #0x178]
	ldr r0, [r4, #0x160]
	ldr r0, [r0]
	bl ArrayLength
	mov r8, r0
	mov r1, r8
	mov r0, #0x10
	mov r2, #0
	bl ArrayNew_Gsi
	cmp r0, #0
	str r0, [r4, #0x164]
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	cmp r8, #0
	mov r7, #0
	ble _022FC82C
	add r6, sp, #0
	mov r5, r7
_022FC7A8:
	ldr r0, [r4, #0x160]
	mov r1, r7
	ldr r0, [r0]
	bl ArrayNth_Gsi
	str r5, [r6]
	str r0, [sp]
	mov r0, r6
	str r5, [r6, #4]
	str r5, [r6, #8]
	str r5, [r6, #0xc]
	bl GhiPostStateInit
	cmp r0, #0
	bne _022FC814
	subs r7, r7, #1
	bmi _022FC7FC
_022FC7E4:
	ldr r0, [r4, #0x164]
	mov r1, r7
	bl ArrayNth_Gsi
	bl GhiPostStateCleanup
	subs r7, r7, #1
	bpl _022FC7E4
_022FC7FC:
	ldr r0, [r4, #0x164]
	bl ArrayFree_Gsi
	mov r0, #0
	add sp, sp, #0x10
	str r0, [r4, #0x164]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022FC814:
	ldr r0, [r4, #0x164]
	mov r1, r6
	bl ArrayAppend_Gsi
	add r7, r7, #1
	cmp r7, r8
	blt _022FC7A8
_022FC82C:
	mov r0, r4
	bl GhiPostGetContentLength
	str r0, [r4, #0x170]
	ldr r0, [r4, #0x160]
	ldr r0, [r0, #0x10]
	cmp r0, #1
	moveq r0, #1
	movne r0, #0
	str r0, [r4, #0x17c]
	mov r0, #1
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end GhiPostInitState

	arm_func_start GhiPostCleanupState
GhiPostCleanupState: ; 0x022FC85C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r0, [r6, #0x164]
	cmp r0, #0
	beq _022FC8B0
	bl ArrayLength
	mov r5, r0
	cmp r5, #0
	mov r4, #0
	ble _022FC8A0
_022FC884:
	ldr r0, [r6, #0x164]
	mov r1, r4
	bl ArrayNth_Gsi
	bl GhiPostStateCleanup
	add r4, r4, #1
	cmp r4, r5
	blt _022FC884
_022FC8A0:
	ldr r0, [r6, #0x164]
	bl ArrayFree_Gsi
	mov r0, #0
	str r0, [r6, #0x164]
_022FC8B0:
	ldr r0, [r6, #0x160]
	cmp r0, #0
	ldrne r1, [r0, #0x18]
	cmpne r1, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	bl ghiFreePost
	mov r0, #0
	str r0, [r6, #0x160]
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end GhiPostCleanupState

	arm_func_start GhiPostStringStateDoPosting
GhiPostStringStateDoPosting: ; 0x022FC8D4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r3, [r0]
	mov sl, r1
	ldr r2, [r3, #0xc]
	cmp r2, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sl, #0x160]
	ldr r0, [r1, #0xc]
	cmp r0, #0
	ldreq r0, [r1, #0x10]
	cmpeq r0, #0
	bne _022FC9F0
	ldr r0, [r3, #0x10]
	cmp r0, #0
	beq _022FC9F0
	ldr r0, _022FCA54 ; =ov00_023184A0
	ldr r8, [r3, #8]
	ldrb r2, [r0]
	ldrb r1, [r0, #1]
	mov r6, #0
	strb r2, [sp]
	strb r1, [sp, #1]
	ldrb r1, [r0, #2]
	ldrb r0, [r0, #3]
	strb r1, [sp, #2]
	strb r0, [sp, #3]
	ldr r0, [sl, #0x194]
	ldrsb r7, [r8]
	cmp r0, #0
	addeq sb, sl, #0x54
	addne sb, sl, #0x78
	cmp r7, #0
	beq _022FCA0C
	ldr r4, _022FCA58 ; =ov00_0231A9C4
	ldr r5, _022FCA5C ; =ov00_0231A898
	mov fp, #0x2b
_022FC968:
	mov r0, r5
	mov r1, r7
	bl strchr
	cmp r0, #0
	beq _022FC98C
	mov r0, sb
	mov r1, r7
	bl GhiAppendCharToBuffer
	b _022FC9DC
_022FC98C:
	cmp r7, #0x20
	bne _022FC9A4
	mov r0, sb
	mov r1, fp
	bl GhiAppendCharToBuffer
	b _022FC9DC
_022FC9A4:
	mov r0, r7, asr #3
	mov r2, r7, lsr #0x1f
	add r0, r7, r0, lsr #28
	rsb r1, r2, r7, lsl #28
	mov r3, r0, asr #4
	add r0, r2, r1, ror #28
	ldrsb r7, [r4, r3]
	ldrsb r3, [r4, r0]
	mov r0, sb
	add r1, sp, #0
	mov r2, #3
	strb r7, [sp, #1]
	strb r3, [sp, #2]
	bl GhiAppendDataToBuffer
_022FC9DC:
	add r6, r6, #1
	ldrsb r7, [r8, r6]
	cmp r7, #0
	bne _022FC968
	b _022FCA0C
_022FC9F0:
	ldr r1, [r3, #8]
	mov r0, sl
	bl GhiTrySendThenBuffer
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FCA0C:
	ldr r0, [sl, #0x194]
	cmp r0, #0
	bne _022FCA4C
	mov r0, sl
	bl GhiSendBufferedData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sl, #0x64]
	ldr r0, [sl, #0x60]
	cmp r1, r0
	bne _022FCA44
	add r0, sl, #0x54
	bl GhiResetBuffer
_022FCA44:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FCA4C:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022FCA54: .word ov00_023184A0
_022FCA58: .word ov00_0231A9C4
_022FCA5C: .word ov00_0231A898
	arm_func_end GhiPostStringStateDoPosting

	arm_func_start GhiPostXmlStateDoPosting
GhiPostXmlStateDoPosting: ; 0x022FCA60
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r2, [r0]
	add r0, sp, #0
	ldr r4, [r2, #8]
	mov r5, #0
	mov r6, r1
	strb r5, [r0]
	strb r5, [r0, #1]
	strb r5, [r0, #2]
	ldr r0, [r6, #0x160]
	ldr r0, [r0, #0x14]
	cmp r0, #0
	beq _022FCAB4
	mov r0, r4
	bl GsXmlWriterGetDataLength
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #30
	add r0, r1, r0, ror #30
	rsb r5, r0, #4
	cmp r5, #4
	moveq r5, #0
_022FCAB4:
	ldr r0, [r6, #0x194]
	cmp r0, #0
	mov r0, r4
	bne _022FCB10
	bl GsXmlWriterGetData
	mov r7, r0
	mov r0, r4
	bl GsXmlWriterGetDataLength
	mov r2, r0
	mov r0, r6
	mov r1, r7
	bl GhiTrySendThenBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	add r1, sp, #0
	mov r0, r6
	mov r2, r5
	bl GhiTrySendThenBuffer
	cmp r0, #0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FCB10:
	bl GsXmlWriterGetData
	mov r7, r0
	mov r0, r4
	bl GsXmlWriterGetDataLength
	mov r2, r0
	mov r1, r7
	add r0, r6, #0x78
	bl GhiAppendDataToBuffer
	cmp r0, #0
	beq _022FCB68
	add r1, sp, #0
	mov r2, r5
	add r0, r6, #0x78
	bl GhiAppendDataToBuffer
	cmp r0, #0
	beq _022FCB68
	ldr r1, [r6, #0x7c]
	ldr r2, [r6, #0x84]
	add r0, r6, #0x54
	bl GhiEncryptDataToBuffer
	cmp r0, #0
	bne _022FCB70
_022FCB68:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FCB70:
	add r0, r6, #0x78
	bl GhiResetBuffer
	mov r0, r6
	bl GhiSendBufferedData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r6, #0x64]
	ldr r0, [r6, #0x60]
	cmp r1, r0
	bne _022FCBA4
	add r0, r6, #0x54
	bl GhiResetBuffer
_022FCBA4:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GhiPostXmlStateDoPosting

	arm_func_start GhiPostFileDiskStateDoPosting
GhiPostFileDiskStateDoPosting: ; 0x022FCBAC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #4
	sub sp, sp, #0x1000
	mov r8, r0
	mov r7, r1
	add r6, sp, #3
	mov r5, #1
	mov r4, #0x1000
_022FCBCC:
	ldr r3, [r8, #8]
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl fread
	mov r2, r0
	cmp r2, #0
	bgt _022FCC0C
	mov r0, #1
	add sp, sp, #4
	str r0, [r7, #0x120]
	mov r0, #0xe
	str r0, [r7, #0x3c]
	add sp, sp, #0x1000
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022FCC0C:
	ldr r0, [r8, #4]
	add r1, r0, r2
	str r1, [r8, #4]
	ldr r0, [r8, #0xc]
	cmp r1, r0
	ble _022FCC44
	mov r0, #1
	add sp, sp, #4
	str r0, [r7, #0x120]
	mov r0, #0xe
	str r0, [r7, #0x3c]
	add sp, sp, #0x1000
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022FCC44:
	mov r0, r7
	mov r1, r6
	bl GhiTrySendThenBuffer
	cmp r0, #0
	addeq sp, sp, #4
	addeq sp, sp, #0x1000
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r2, [r8, #4]
	ldr r1, [r8, #0xc]
	cmp r2, r1
	bne _022FCCE8
	ldr r0, [r7, #0x160]
	ldr r0, [r0, #0x14]
	cmp r0, #0
	beq _022FCCD8
	add r1, sp, #0
	mov r0, #0
	strb r0, [r1]
	strb r0, [r1, #1]
	strb r0, [r1, #2]
	ldr r0, [r8, #0xc]
	mov r2, r0, lsr #0x1f
	rsb r0, r2, r0, lsl #30
	add r0, r2, r0, ror #30
	rsb r2, r0, #4
	cmp r2, #4
	beq _022FCCD8
	cmp r2, #0
	ble _022FCCD8
	mov r0, r7
	bl GhiTrySendThenBuffer
	cmp r0, #0
	addeq sp, sp, #4
	addeq sp, sp, #0x1000
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022FCCD8:
	add sp, sp, #4
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022FCCE8:
	cmp r0, #1
	beq _022FCBCC
	mov r0, #2
	add sp, sp, #4
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	arm_func_end GhiPostFileDiskStateDoPosting

	arm_func_start GhiPostFileMemoryStateDoPosting
GhiPostFileMemoryStateDoPosting: ; 0x022FCD00
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	mov r5, r0
	ldr r2, [r5]
	mov r4, r1
	ldr r7, [r2, #0xc]
	cmp r7, #0
	addeq sp, sp, #8
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r4, #0x194]
	cmp r0, #0
	bne _022FCE00
	mvn r6, #0
_022FCD38:
	ldr r3, [r5, #4]
	ldr r1, [r2, #8]
	mov r0, r4
	add r1, r1, r3
	sub r2, r7, r3
	bl GhiDoSend
	cmp r0, r6
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r5, #4]
	add r1, r1, r0
	str r1, [r5, #4]
	ldr r2, [r5]
	ldr r7, [r2, #0xc]
	cmp r7, r1
	bne _022FCDEC
	ldr r0, [r4, #0x160]
	ldr r0, [r0, #0x14]
	cmp r0, #0
	beq _022FCDE0
	add r1, sp, #3
	mov r0, #0
	strb r0, [r1]
	strb r0, [r1, #1]
	strb r0, [r1, #2]
	ldr r0, [r5]
	ldr r0, [r0, #0xc]
	mov r2, r0, lsr #0x1f
	rsb r0, r2, r0, lsl #30
	add r0, r2, r0, ror #30
	rsb r2, r0, #4
	cmp r2, #4
	beq _022FCDE0
	cmp r2, #0
	ble _022FCDE0
	mov r0, r4
	bl GhiTrySendThenBuffer
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022FCDE0:
	add sp, sp, #8
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FCDEC:
	cmp r0, #0
	bne _022FCD38
	add sp, sp, #8
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FCE00:
	ldr r6, _022FCED8 ; =0x00003F01
_022FCE04:
	ldr r3, [r5, #4]
	ldr r1, [r2, #8]
	sub r7, r7, r3
	cmp r7, r6
	movge r7, r6
	mov r0, r4
	mov r2, r7
	add r1, r1, r3
	bl GhiTrySendThenBuffer
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r5, #4]
	add r1, r1, r7
	str r1, [r5, #4]
	ldr r2, [r5]
	ldr r7, [r2, #0xc]
	cmp r7, r1
	bne _022FCEC4
	ldr r0, [r4, #0x160]
	ldr r0, [r0, #0x14]
	cmp r0, #0
	beq _022FCEB8
	add r1, sp, #0
	mov r0, #0
	strb r0, [r1]
	strb r0, [r1, #1]
	strb r0, [r1, #2]
	ldr r0, [r5]
	ldr r0, [r0, #0xc]
	mov r2, r0, lsr #0x1f
	rsb r0, r2, r0, lsl #30
	add r0, r2, r0, ror #30
	rsb r2, r0, #4
	cmp r2, #4
	beq _022FCEB8
	cmp r2, #0
	ble _022FCEB8
	mov r0, r4
	bl GhiTrySendThenBuffer
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022FCEB8:
	add sp, sp, #8
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FCEC4:
	cmp r0, #1
	beq _022FCE04
	mov r0, #2
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022FCED8: .word 0x00003F01
	arm_func_end GhiPostFileMemoryStateDoPosting

	arm_func_start GhiPostStateDoPosting
GhiPostStateDoPosting: ; 0x022FCEDC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x820
	mov r8, r0
	mov r6, #0
	ldr r4, [r8, #4]
	sub r0, r6, #1
	mov r7, r1
	cmp r4, r0
	bne _022FD518
	str r6, [r8, #4]
	ldr sb, [r7, #0x160]
	ldr r0, [sb, #0xc]
	cmp r0, #0
	ldreq r0, [sb, #0x10]
	cmpeq r0, #0
	bne _022FCF48
	ldr r1, [r8]
	cmp r2, #0
	add r0, sp, #0x20
	ldr r2, [r1, #4]
	beq _022FCF3C
	ldr r1, _022FD580 ; =ov00_0231A9D8
	bl OS_SPrintf
	b _022FD450
_022FCF3C:
	ldr r1, _022FD584 ; =ov00_0231A9DC
	bl OS_SPrintf
	b _022FD450
_022FCF48:
	ldr sl, [r8]
	ldr r1, [sl]
	cmp r1, #0
	bne _022FCF78
	cmp r2, #0
	ldrne r2, _022FD588 ; =ov00_0231A9E4
	ldr r3, [sl, #4]
	ldreq r2, _022FD58C ; =ov00_0231AA0C
	ldr r1, _022FD590 ; =ov00_0231AA38
	add r0, sp, #0x20
	bl OS_SPrintf
	b _022FD450
_022FCF78:
	cmp r1, #3
	bne _022FD1FC
	ldr r0, [sb, #0x14]
	cmp r0, #0
	beq _022FD1F0
	mov r0, #8
	cmp r2, #0
	strb r0, [sp, #0x14]
	andne r0, r0, #0xff
	orrne r0, r0, #4
	strneb r0, [sp, #0x14]
	cmp r3, #0
	ldrneb r0, [sp, #0x14]
	mov r2, #0x20
	mov r1, #0
	orrne r0, r0, #2
	strneb r0, [sp, #0x14]
	ldr r0, _022FD594 ; =ov00_0231A990
	mov r6, #0
	strb r2, [sp, #0x15]
	strh r1, [sp, #0x16]
	bl strlen
	mov r4, r0
	ldr r0, _022FD594 ; =ov00_0231A990
	bl strlen
	mov r1, r0, lsl #0x10
	mov r0, r4, lsl #0x10
	mov r0, r0, asr #0x10
	mov r0, r0, lsl #0x10
	mov r1, r1, asr #0x10
	mov r2, r0, lsr #0x10
	mov r0, r1, lsl #0x10
	mov r1, r2, asr #8
	mov r0, r0, lsr #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r1, r1, r0
	ldr r0, _022FD598 ; =ov00_0231A998
	strh r1, [sp, #0x18]
	bl strlen
	mov r4, r0
	ldr r0, _022FD598 ; =ov00_0231A998
	bl strlen
	mov r1, r4, lsl #0x10
	mov r2, r1, asr #0x10
	mov r1, r0, lsl #0x10
	mov r0, r2, lsl #0x10
	mov r1, r1, asr #0x10
	mov r2, r0, lsr #0x10
	mov r0, r1, lsl #0x10
	mov r1, r2, asr #8
	mov r0, r0, lsr #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp, #0x1a]
	ldr r0, [r8]
	ldr r0, [r0, #8]
	bl GsXmlWriterGetDataLength
	ldr r1, [r8]
	mov sb, r0
	ldr r0, [r1, #8]
	bl GsXmlWriterGetDataLength
	ldr r1, [r8]
	mov r5, r0
	ldr r0, [r1, #8]
	bl GsXmlWriterGetDataLength
	ldr r1, [r8]
	mov r4, r0
	ldr r0, [r1, #8]
	bl GsXmlWriterGetDataLength
	mov r2, r5, lsl #8
	and r3, r2, #0xff0000
	mov r2, r4, lsr #0x18
	mov r0, r0, lsr #8
	mov r1, sb, lsl #0x18
	and r2, r2, #0xff
	and r0, r0, #0xff00
	orr r0, r2, r0
	orr r0, r3, r0
	and r1, r1, #0xff000000
	orr r0, r1, r0
	add r4, sp, #0x20
	add r3, sp, #0x14
	str r0, [sp, #0x1c]
	mov r2, #6
_022FD0D0:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [r4]
	strb r0, [r4, #1]
	add r4, r4, #2
	subs r2, r2, #1
	bne _022FD0D0
	add r0, sp, #0x20
	add r6, r6, #0xc
	ldr r3, _022FD594 ; =ov00_0231A990
	add r4, r0, r6
	mov r2, #4
_022FD104:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [r4]
	strb r0, [r4, #1]
	add r4, r4, #2
	subs r2, r2, #1
	bne _022FD104
	ldr r0, _022FD594 ; =ov00_0231A990
	bl strlen
	add r6, r6, r0
	ldr r0, _022FD594 ; =ov00_0231A990
	bl strlen
	and r0, r0, #3
	rsb r0, r0, #4
	cmp r0, #4
	beq _022FD170
	cmp r0, #0
	sub r2, r0, #1
	ble _022FD170
	mov r1, #0
	add r0, sp, #0x20
_022FD15C:
	strb r1, [r0, r6]
	cmp r2, #0
	add r6, r6, #1
	sub r2, r2, #1
	bgt _022FD15C
_022FD170:
	add r0, sp, #0x20
	ldr r3, _022FD598 ; =ov00_0231A998
	add r4, r0, r6
	mov r2, #0x15
_022FD180:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [r4]
	strb r0, [r4, #1]
	add r4, r4, #2
	subs r2, r2, #1
	bne _022FD180
	ldr r0, _022FD598 ; =ov00_0231A998
	bl strlen
	add r6, r6, r0
	ldr r0, _022FD598 ; =ov00_0231A998
	bl strlen
	and r0, r0, #3
	rsb r0, r0, #4
	cmp r0, #4
	beq _022FD450
	cmp r0, #0
	sub r2, r0, #1
	ble _022FD450
	mov r1, #0
	add r0, sp, #0x20
_022FD1D8:
	strb r1, [r0, r6]
	cmp r2, #0
	add r6, r6, #1
	sub r2, r2, #1
	bgt _022FD1D8
	b _022FD450
_022FD1F0:
	mov r0, #0
	strb r0, [sp, #0x20]
	b _022FD450
_022FD1FC:
	sub r0, r1, #1
	cmp r0, #1
	bhi _022FD450
	cmp r1, #1
	ldrne r5, [sl, #0xc]
	ldrne r1, [sl, #0x10]
	ldrne r4, [sl, #0x14]
	bne _022FD228
	ldr r5, [r8, #0xc]
	ldr r1, [sl, #0xc]
	ldr r4, [sl, #0x10]
_022FD228:
	ldr r0, [sb, #0x14]
	cmp r0, #0
	beq _022FD430
	mov r0, #8
	strb r0, [sp, #8]
	cmp r2, #0
	andne r0, r0, #0xff
	orrne r0, r0, #4
	strneb r0, [sp, #8]
	cmp r3, #0
	ldrneb r0, [sp, #8]
	mov r1, #0x10
	strb r1, [sp, #9]
	orrne r0, r0, #2
	strneb r0, [sp, #8]
	mov r0, #0
	strh r0, [sp, #0xa]
	ldr r0, [r8]
	mov r6, #0
	ldr sl, [r0, #4]
	mov r0, sl
	bl strlen
	mov sb, r0
	mov r0, sl
	bl strlen
	mov r1, r0, lsl #0x10
	mov r0, sb, lsl #0x10
	mov r0, r0, asr #0x10
	mov r0, r0, lsl #0x10
	mov r1, r1, asr #0x10
	mov r2, r0, lsr #0x10
	mov r0, r1, lsl #0x10
	mov r1, r2, asr #8
	mov r0, r0, lsr #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r1, r1, r0
	mov r0, r4
	strh r1, [sp, #0xc]
	bl strlen
	mov sb, r0
	mov r0, r4
	bl strlen
	mov r1, sb, lsl #0x10
	mov r2, r1, asr #0x10
	mov r1, r0, lsl #0x10
	mov r0, r2, lsl #0x10
	mov r2, r0, lsr #0x10
	mov r1, r1, asr #0x10
	mov ip, r5, lsr #0x18
	mov r3, r2, asr #8
	mov r1, r1, lsl #0x10
	mov r2, r1, lsr #8
	mov r1, r5, lsl #0x18
	mov sb, r5, lsr #8
	mov r0, r5, lsl #8
	and r5, sb, #0xff00
	and ip, ip, #0xff
	and sb, r0, #0xff0000
	orr r0, ip, r5
	and r3, r3, #0xff
	and r2, r2, #0xff00
	orr r2, r3, r2
	strh r2, [sp, #0xe]
	and r1, r1, #0xff000000
	orr r0, sb, r0
	orr r0, r1, r0
	add r5, sp, #0x20
	add r3, sp, #8
	str r0, [sp, #0x10]
	mov r2, #6
_022FD344:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [r5]
	strb r0, [r5, #1]
	add r5, r5, #2
	subs r2, r2, #1
	bne _022FD344
	ldr r0, [r8]
	add r2, sp, #0x20
	add r6, r6, #0xc
	ldr r1, [r0, #4]
	add r0, r2, r6
	bl strcpy
	ldr r0, [r8]
	ldr r5, [r0, #4]
	mov r0, r5
	bl strlen
	add r6, r6, r0
	mov r0, r5
	bl strlen
	and r0, r0, #3
	rsb r0, r0, #4
	cmp r0, #4
	beq _022FD3D0
	cmp r0, #0
	sub r2, r0, #1
	ble _022FD3D0
	mov r1, #0
	add r0, sp, #0x20
_022FD3BC:
	strb r1, [r0, r6]
	cmp r2, #0
	add r6, r6, #1
	sub r2, r2, #1
	bgt _022FD3BC
_022FD3D0:
	add r0, sp, #0x20
	mov r1, r4
	add r0, r0, r6
	bl strcpy
	mov r0, r4
	bl strlen
	add r6, r6, r0
	mov r0, r4
	bl strlen
	and r0, r0, #3
	rsb r0, r0, #4
	cmp r0, #4
	beq _022FD450
	cmp r0, #0
	sub r2, r0, #1
	ble _022FD450
	mov r1, #0
	add r0, sp, #0x20
_022FD418:
	strb r1, [r0, r6]
	cmp r2, #0
	add r6, r6, #1
	sub r2, r2, #1
	bgt _022FD418
	b _022FD450
_022FD430:
	stmia sp, {r1, r4}
	cmp r2, #0
	ldrne r2, _022FD588 ; =ov00_0231A9E4
	ldr r3, [sl, #4]
	ldreq r2, _022FD58C ; =ov00_0231AA0C
	ldr r1, _022FD59C ; =ov00_0231AA68
	add r0, sp, #0x20
	bl OS_SPrintf
_022FD450:
	ldr r0, [r7, #0x194]
	cmp r0, #0
	bne _022FD4AC
	cmp r6, #0
	bne _022FD470
	add r0, sp, #0x20
	bl strlen
	mov r6, r0
_022FD470:
	add r1, sp, #0x20
	mov r0, r7
	mov r2, r6
	bl GhiTrySendThenBuffer
	cmp r0, #0
	addeq sp, sp, #0x820
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	cmp r0, #2
	addeq sp, sp, #0x820
	moveq r0, #2
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	add r0, r7, #0x54
	bl GhiResetBuffer
	b _022FD518
_022FD4AC:
	cmp r6, #0
	bne _022FD4C0
	add r0, sp, #0x20
	bl strlen
	mov r6, r0
_022FD4C0:
	add r1, sp, #0x20
	mov r2, r6
	add r0, r7, #0x54
	bl GhiEncryptDataToBuffer
	cmp r0, #0
	addeq sp, sp, #0x820
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	mov r0, r7
	bl GhiSendBufferedData
	cmp r0, #0
	addeq sp, sp, #0x820
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, [r7, #0x64]
	ldr r0, [r7, #0x60]
	cmp r1, r0
	addlt sp, sp, #0x820
	movlt r0, #2
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	add r0, r7, #0x54
	bl GhiResetBuffer
_022FD518:
	ldr r0, [r8]
	ldr r0, [r0]
	cmp r0, #0
	bne _022FD53C
	mov r0, r8
	mov r1, r7
	bl GhiPostStringStateDoPosting
	add sp, sp, #0x820
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022FD53C:
	cmp r0, #3
	bne _022FD558
	mov r0, r8
	mov r1, r7
	bl GhiPostXmlStateDoPosting
	add sp, sp, #0x820
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022FD558:
	cmp r0, #1
	mov r0, r8
	mov r1, r7
	bne _022FD574
	bl GhiPostFileDiskStateDoPosting
	add sp, sp, #0x820
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_022FD574:
	bl GhiPostFileMemoryStateDoPosting
	add sp, sp, #0x820
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022FD580: .word ov00_0231A9D8
_022FD584: .word ov00_0231A9DC
_022FD588: .word ov00_0231A9E4
_022FD58C: .word ov00_0231AA0C
_022FD590: .word ov00_0231AA38
_022FD594: .word ov00_0231A990
_022FD598: .word ov00_0231A998
_022FD59C: .word ov00_0231AA68
	arm_func_end GhiPostStateDoPosting

	arm_func_start GhiPostDoPosting
GhiPostDoPosting: ; 0x022FD5A0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	ldr r0, [sl, #0x164]
	bl ArrayLength
	ldr r2, [sl, #0x64]
	ldr r1, [sl, #0x60]
	mov r8, r0
	cmp r2, r1
	bge _022FD614
	mov r0, sl
	bl GhiSendBufferedData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sl, #0x64]
	ldr r0, [sl, #0x60]
	cmp r1, r0
	movlt r0, #2
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sl, #0x54
	bl GhiResetBuffer
	ldr r0, [sl, #0x17c]
	cmp r0, #0
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sl, #0x168]
	cmp r0, r8
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FD614:
	ldr r0, [sl, #0x17c]
	cmp r0, #0
	beq _022FD684
	ldr r1, [sl, #0x160]
	ldr r0, [r1, #0xc]
	cmp r0, #0
	ldreq r0, [r1, #0x10]
	cmpeq r0, #0
	beq _022FD67C
	ldr r0, _022FD79C ; =ov00_0231AABC
	bl strlen
	mov r2, r0
	ldr r1, _022FD79C ; =ov00_0231AABC
	mov r0, sl
	bl GhiTrySendThenBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #2
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sl, #0x17c]
	cmp r0, #1
	bne _022FD684
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FD67C:
	mov r0, #0
	str r0, [sl, #0x17c]
_022FD684:
	ldr r1, [sl, #0x168]
	cmp r1, r8
	bge _022FD70C
	mov r5, #0
	mov r6, #1
	mov fp, r5
	mov r4, r6
_022FD6A0:
	ldr r0, [sl, #0x164]
	bl ArrayNth_Gsi
	mov r7, r0
	ldr r0, [sl, #0x164]
	ldr sb, [sl, #0x168]
	bl ArrayLength
	sub r0, r0, #1
	cmp sb, r0
	moveq r3, r6
	movne r3, r5
	cmp sb, #0
	moveq r2, r4
	movne r2, fp
	mov r0, r7
	mov r1, sl
	bl GhiPostStateDoPosting
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #2
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sl, #0x168]
	add r1, r0, #1
	str r1, [sl, #0x168]
	cmp r1, r8
	blt _022FD6A0
_022FD70C:
	ldr r0, [sl, #0x194]
	cmp r0, #0
	beq _022FD744
	ldr r2, [sl, #0x84]
	cmp r2, #0
	ble _022FD744
	ldr r1, [sl, #0x7c]
	add r0, sl, #0x54
	bl GhiEncryptDataToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sl, #0x78
	bl GhiResetBuffer
_022FD744:
	ldr r1, [sl, #0x160]
	ldr r0, [r1, #0xc]
	cmp r0, #0
	beq _022FD784
	ldr r0, [r1, #0x14]
	cmp r0, #0
	bne _022FD784
	ldr r0, _022FD7A0 ; =ov00_0231AAC0
	bl strlen
	mov r2, r0
	ldr r1, _022FD7A0 ; =ov00_0231AAC0
	mov r0, sl
	bl GhiTrySendThenBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FD784:
	ldr r1, [sl, #0x64]
	ldr r0, [sl, #0x60]
	cmp r1, r0
	movlt r0, #2
	movge r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022FD79C: .word ov00_0231AABC
_022FD7A0: .word ov00_0231AAC0
	arm_func_end GhiPostDoPosting

	arm_func_start GhiParseUrl
GhiParseUrl: ; 0x022FD7A4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r5, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r4, [r5, #0x14]
	cmp r4, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, _022FD910 ; =ov00_0231AAEC
	mov r0, r4
	mov r2, #7
	bl strncmp
	cmp r0, #0
	bne _022FD7EC
	mov r0, #0
	str r0, [r5, #0x28]
	add r4, r4, #7
	b _022FD81C
_022FD7EC:
	ldr r1, _022FD914 ; =ov00_0231AAF4
	mov r0, r4
	mov r2, #8
	bl strncmp
	cmp r0, #0
	bne _022FD814
	mov r0, #1
	str r0, [r5, #0x28]
	add r4, r4, #8
	b _022FD81C
_022FD814:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FD81C:
	ldr r1, _022FD918 ; =ov00_0231AB00
	mov r0, r4
	bl strcspn
	mov r6, r0
	ldrsb r7, [r4, r6]
	mov r1, #0
	mov r0, r4
	strb r1, [r4, r6]
	bl goastrdup
	str r0, [r5, #0x18]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	strb r7, [r4, r6]
	ldrsb r0, [r4, r6]!
	cmp r0, #0x3a
	bne _022FD898
	add r4, r4, #1
	mov r0, r4
	bl atoi
	strh r0, [r5, #0x20]
	ldrh r0, [r5, #0x20]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022FD880:
	ldrsb r0, [r4, #1]!
	cmp r0, #0
	beq _022FD8B0
	cmp r0, #0x2f
	bne _022FD880
	b _022FD8B0
_022FD898:
	ldr r0, [r5, #0x28]
	cmp r0, #1
	ldreq r0, _022FD91C ; =0x000001BB
	streqh r0, [r5, #0x20]
	movne r0, #0x50
	strneh r0, [r5, #0x20]
_022FD8B0:
	ldrsb r0, [r4]
	cmp r0, #0
	ldreq r4, _022FD920 ; =ov00_0231AB04
	mov r0, r4
	bl goastrdup
	mov r1, #0x20
	mov r7, r0
	str r0, [r5, #0x24]
	bl strchr
	cmp r0, #0
	beq _022FD900
	mov r6, #0x2b
	mov r4, #0x20
_022FD8E4:
	strb r6, [r0]
	ldr r7, [r5, #0x24]
	mov r1, r4
	mov r0, r7
	bl strchr
	cmp r0, #0
	bne _022FD8E4
_022FD900:
	cmp r7, #0
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022FD910: .word ov00_0231AAEC
_022FD914: .word ov00_0231AAF4
_022FD918: .word ov00_0231AB00
_022FD91C: .word 0x000001BB
_022FD920: .word ov00_0231AB04
	arm_func_end GhiParseUrl

	arm_func_start GhiDoSocketInit
GhiDoSocketInit: ; 0x022FD924
	stmdb sp!, {r4, lr}
	mov r1, #0
	mov r4, r0
	mov r2, r1
	bl GhiCallProgressCallback
	bl SocketStartUp_Ghi
	mov r0, r4
	bl GhiParseUrl
	cmp r0, #0
	bne _022FD960
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #3
	str r0, [r4, #0x3c]
	ldmia sp!, {r4, pc}
_022FD960:
	ldr r1, [r4, #0x28]
	cmp r1, #1
	ldreq r0, [r4, #0x194]
	cmpeq r0, #0
	bne _022FD984
	ldr r0, [r4, #4]
	mov r1, #1
	bl GhttpSetRequestEncryptionEngine
	b _022FD9A0
_022FD984:
	cmp r1, #1
	ldrne r0, [r4, #0x194]
	cmpne r0, #0
	beq _022FD9A0
	ldr r0, [r4, #4]
	mov r1, #0
	bl GhttpSetRequestEncryptionEngine
_022FD9A0:
	mov r1, #0
	mov r3, #1
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	ldmia sp!, {r4, pc}
	arm_func_end GhiDoSocketInit

	arm_func_start GhiDoHostLookup
GhiDoHostLookup: ; 0x022FD9BC
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	ldr r1, [r4, #0x1b0]
	cmp r1, #0
	beq _022FD9E8
	mov r1, #0
	mov r3, #2
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	ldmia sp!, {r3, r4, r5, pc}
_022FD9E8:
	ldr r5, [r4, #0x188]
	cmp r5, #0
	bne _022FDA04
	ldr r0, _022FDA94 ; =ov00_023289AC
	ldr r5, [r0]
	cmp r5, #0
	ldreq r5, [r4, #0x18]
_022FDA04:
	mov r0, r5
	bl inet_addr
	mvn r1, #0
	str r0, [r4, #0x1c]
	cmp r0, r1
	bne _022FDA50
	mov r0, r5
	add r1, r4, #0x1b0
	bl GsiStartResolvingHostname
	mvn r1, #0
	cmp r0, r1
	bne _022FDA50
	mov r0, #0
	str r0, [r4, #0x1b0]
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #4
	str r0, [r4, #0x3c]
	ldmia sp!, {r3, r4, r5, pc}
_022FDA50:
	ldr r1, [r4, #0x1c]
	mvn r0, #0
	cmp r1, r0
	mov r1, #0
	bne _022FDA7C
	mov r3, #2
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	ldmia sp!, {r3, r4, r5, pc}
_022FDA7C:
	mov r3, #3
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022FDA94: .word ov00_023289AC
	arm_func_end GhiDoHostLookup

	arm_func_start GhiDoLookupPending
GhiDoLookupPending: ; 0x022FDA98
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x1b0]
	bl GsiGetResolvedIP
	mvn r1, #0
	str r0, [r4, #0x1c]
	cmp r0, r1
	bne _022FDAD4
	mov r0, #0
	str r0, [r4, #0x1b0]
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #4
	str r0, [r4, #0x3c]
	ldmia sp!, {r4, pc}
_022FDAD4:
	cmp r0, #0
	mov r1, #0
	bne _022FDAF8
	mov r3, #2
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	ldmia sp!, {r4, pc}
_022FDAF8:
	mov r0, r4
	mov r2, r1
	str r1, [r4, #0x1b0]
	mov r3, #3
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	ldmia sp!, {r4, pc}
	arm_func_end GhiDoLookupPending

	arm_func_start GhiDoConnecting
GhiDoConnecting: ; 0x022FDB14
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	mov r4, r0
	ldr r1, [r4, #0x4c]
	mvn r0, #0
	cmp r1, r0
	bne _022FDCC0
	mov r0, #2
	mov r1, #1
	mov r2, #0
	bl SocketCreate
	mvn r1, #0
	str r0, [r4, #0x4c]
	cmp r0, r1
	bne _022FDB74
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #5
	str r0, [r4, #0x3c]
	ldr r0, [r4, #0x4c]
	bl GOAGetLastError
	add sp, sp, #0x10
	str r0, [r4, #0x50]
	ldmia sp!, {r4, pc}
_022FDB74:
	mov r1, #0
	bl SetSockBlocking
	cmp r0, #0
	bne _022FDBA8
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #5
	str r0, [r4, #0x3c]
	ldr r0, [r4, #0x4c]
	bl GOAGetLastError
	add sp, sp, #0x10
	str r0, [r4, #0x50]
	ldmia sp!, {r4, pc}
_022FDBA8:
	ldr r0, [r4, #0x158]
	cmp r0, #0
	beq _022FDBC4
	ldr r1, _022FDD70 ; =ov00_0231A7F4
	ldr r0, [r4, #0x4c]
	ldr r1, [r1]
	bl SetReceiveBufferSize
_022FDBC4:
	add r2, sp, #8
	mov r1, #0
	str r1, [r2]
	mov r0, #2
	str r1, [r2, #4]
	strb r0, [sp, #9]
	ldr r0, [r4, #0x188]
	cmp r0, #0
	beq _022FDC0C
	add r0, r4, #0x100
	ldrh r0, [r0, #0x8c]
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp, #0xa]
	b _022FDC5C
_022FDC0C:
	ldr r0, _022FDD74 ; =ov00_023289AC
	ldr r0, [r0]
	cmp r0, #0
	beq _022FDC40
	ldr r0, _022FDD78 ; =ov00_023289A8
	ldrh r0, [r0]
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp, #0xa]
	b _022FDC5C
_022FDC40:
	ldrh r0, [r4, #0x20]
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp, #0xa]
_022FDC5C:
	ldr r0, [r4, #0x1c]
	add r1, sp, #8
	str r0, [sp, #0xc]
	ldr r0, [r4, #0x4c]
	mov r2, #8
	bl SocketConnect
	mvn r1, #0
	cmp r0, r1
	bne _022FDCC0
	ldr r0, [r4, #0x4c]
	bl GOAGetLastError
	mvn r2, #5
	cmp r0, r2
	subne r1, r2, #0x14
	cmpne r0, r1
	subne r1, r2, #0x46
	cmpne r0, r1
	beq _022FDCC0
	mov r1, #1
	str r1, [r4, #0x120]
	mov r1, #6
	str r1, [r4, #0x3c]
	add sp, sp, #0x10
	str r0, [r4, #0x50]
	ldmia sp!, {r4, pc}
_022FDCC0:
	ldr r0, [r4, #0x4c]
	add r2, sp, #4
	add r3, sp, #0
	mov r1, #0
	bl GSISocketSelect
	mvn r1, #0
	cmp r0, r1
	beq _022FDCF4
	cmp r0, #1
	bne _022FDD28
	ldr r1, [sp]
	cmp r1, #0
	beq _022FDD28
_022FDCF4:
	mov r1, #1
	mov r2, #6
	str r1, [r4, #0x120]
	sub r1, r2, #7
	cmp r0, r1
	str r2, [r4, #0x3c]
	movne r0, #0
	bne _022FDD1C
	ldr r0, [r4, #0x4c]
	bl GOAGetLastError
_022FDD1C:
	add sp, sp, #0x10
	str r0, [r4, #0x50]
	ldmia sp!, {r4, pc}
_022FDD28:
	cmp r0, #1
	addne sp, sp, #0x10
	ldmneia sp!, {r4, pc}
	ldr r0, [sp, #4]
	cmp r0, #0
	addeq sp, sp, #0x10
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #0x194]
	mov r1, #0
	cmp r0, #0
	moveq r0, #5
	movne r0, #4
	str r0, [r4, #0x10]
	mov r0, r4
	mov r2, r1
	bl GhiCallProgressCallback
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_022FDD70: .word ov00_0231A7F4
_022FDD74: .word ov00_023289AC
_022FDD78: .word ov00_023289A8
	arm_func_end GhiDoConnecting

	arm_func_start GhiDoSecuringSession
GhiDoSecuringSession: ; 0x022FDD7C
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	sub sp, sp, #0x400
	mov r4, r0
	ldr r1, [r4, #0x198]
	cmp r1, #0
	bne _022FDDC8
	ldr r2, [r4, #0x1a0]
	add r1, r4, #0x190
	blx r2
	cmp r0, #3
	bne _022FDDC8
	mov r0, #1
	add sp, sp, #8
	str r0, [r4, #0x120]
	mov r0, #0x11
	add sp, sp, #0x400
	str r0, [r4, #0x3c]
	ldmia sp!, {r4, pc}
_022FDDC8:
	ldr r1, [r4, #0x64]
	ldr r0, [r4, #0x60]
	cmp r1, r0
	bge _022FDE10
	mov r0, r4
	bl GhiSendBufferedData
	cmp r0, #0
	addeq sp, sp, #8
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, pc}
	ldr r1, [r4, #0x64]
	ldr r0, [r4, #0x60]
	cmp r1, r0
	addlt sp, sp, #8
	addlt sp, sp, #0x400
	ldmltia sp!, {r4, pc}
	add r0, r4, #0x54
	bl GhiResetBuffer
_022FDE10:
	ldr r3, _022FDEE4 ; =0x00000401
	add r1, sp, #4
	add r2, sp, #0
	mov r0, r4
	str r3, [sp]
	bl GhiDoReceive
	sub r1, r0, #2
	cmp r1, #1
	bhi _022FDE50
	mov r0, #1
	add sp, sp, #8
	str r0, [r4, #0x120]
	mov r0, #0x11
	add sp, sp, #0x400
	str r0, [r4, #0x3c]
	ldmia sp!, {r4, pc}
_022FDE50:
	cmp r0, #0
	addne sp, sp, #8
	addne sp, sp, #0x400
	ldmneia sp!, {r4, pc}
	ldr r2, [sp]
	add r1, sp, #4
	add r0, r4, #0xc0
	bl GhiAppendDataToBuffer
	cmp r0, #0
	addeq sp, sp, #8
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, pc}
	mov r0, r4
	bl GhiDecryptReceivedData
	cmp r0, #0
	bne _022FDEAC
	mov r0, #1
	add sp, sp, #8
	str r0, [r4, #0x120]
	mov r0, #0x11
	add sp, sp, #0x400
	str r0, [r4, #0x3c]
	ldmia sp!, {r4, pc}
_022FDEAC:
	ldr r0, [r4, #0x19c]
	cmp r0, #0
	addeq sp, sp, #8
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, pc}
	mov r1, #0
	mov r3, #5
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	add sp, sp, #8
	add sp, sp, #0x400
	ldmia sp!, {r4, pc}
	.align 2, 0
_022FDEE4: .word 0x00000401
	arm_func_end GhiDoSecuringSession

	arm_func_start GhiDoSendingRequest
GhiDoSendingRequest: ; 0x022FDEE8
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x10
	mov r5, r0
	ldr r0, [r5, #0x60]
	cmp r0, #0
	bne _022FE110
	ldr r0, [r5, #0x194]
	cmp r0, #0
	addeq r4, r5, #0x54
	ldr r0, [r5, #0x160]
	addne r4, r5, #0x78
	cmp r0, #0
	beq _022FDF2C
	ldr r0, [r5, #0x180]
	cmp r0, #0
	ldreq r1, _022FE180 ; =ov00_0231AB08
	beq _022FDF3C
_022FDF2C:
	ldr r0, [r5, #0xc]
	cmp r0, #3
	ldreq r1, _022FE184 ; =ov00_0231AB10
	ldrne r1, _022FE188 ; =ov00_0231AB18
_022FDF3C:
	mov r0, r4
	mov r2, #0
	bl GhiAppendDataToBuffer
	ldr r0, [r5, #0x188]
	mov r2, #0
	cmp r0, #0
	ldreq r0, _022FE18C ; =ov00_023289AC
	ldreq r0, [r0]
	cmpeq r0, #0
	beq _022FDF74
	ldr r1, [r5, #0x14]
	mov r0, r4
	bl GhiAppendDataToBuffer
	b _022FDF80
_022FDF74:
	ldr r1, [r5, #0x24]
	mov r0, r4
	bl GhiAppendDataToBuffer
_022FDF80:
	ldr r1, _022FE190 ; =ov00_0231AB20
	mov r0, r4
	mov r2, #0
	bl GhiAppendDataToBuffer
	ldrh r0, [r5, #0x20]
	cmp r0, #0x50
	bne _022FDFB0
	ldr r2, [r5, #0x18]
	ldr r1, _022FE194 ; =ov00_0231AB2C
	mov r0, r4
	bl ghiAppendHeaderToBuffer
	b _022FDFF8
_022FDFB0:
	ldr r1, _022FE198 ; =ov00_0231AB34
	mov r0, r4
	mov r2, #0
	bl GhiAppendDataToBuffer
	ldr r1, [r5, #0x18]
	mov r0, r4
	mov r2, #0
	bl GhiAppendDataToBuffer
	mov r0, r4
	mov r1, #0x3a
	bl GhiAppendCharToBuffer
	ldrh r1, [r5, #0x20]
	mov r0, r4
	bl ghiAppendIntToBuffer
	mov r0, r4
	ldr r1, _022FE19C ; =ov00_0231AB3C
	mov r2, #2
	bl GhiAppendDataToBuffer
_022FDFF8:
	ldr r0, [r5, #0x2c]
	cmp r0, #0
	beq _022FE014
	ldr r1, _022FE1A0 ; =ov00_0231AB40
	bl strstr
	cmp r0, #0
	bne _022FE024
_022FE014:
	ldr r1, _022FE1A0 ; =ov00_0231AB40
	ldr r2, _022FE1A4 ; =ov00_0231AB4C
	mov r0, r4
	bl ghiAppendHeaderToBuffer
_022FE024:
	ldr r0, [r5, #0x38]
	cmp r0, #0
	beq _022FE044
	ldr r1, _022FE1A8 ; =ov00_0231AB5C
	ldr r2, _022FE1AC ; =ov00_0231AB68
	mov r0, r4
	bl ghiAppendHeaderToBuffer
	b _022FE054
_022FE044:
	ldr r1, _022FE1A8 ; =ov00_0231AB5C
	ldr r2, _022FE1B0 ; =ov00_0231AB74
	mov r0, r4
	bl ghiAppendHeaderToBuffer
_022FE054:
	ldr r0, [r5, #0x160]
	cmp r0, #0
	beq _022FE0A4
	ldr r0, [r5, #0x180]
	cmp r0, #0
	bne _022FE0A4
	ldr r2, [r5, #0x170]
	ldr r1, _022FE1B4 ; =ov00_0231AB7C
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _022FE1B8 ; =ov00_0231AB80
	add r2, sp, #0
	mov r0, r4
	bl ghiAppendHeaderToBuffer
	mov r0, r5
	bl GhiPostGetContentType
	mov r2, r0
	ldr r1, _022FE1BC ; =ov00_0231AB90
	mov r0, r4
	bl ghiAppendHeaderToBuffer
_022FE0A4:
	ldr r1, [r5, #0x2c]
	cmp r1, #0
	beq _022FE0BC
	mov r0, r4
	mov r2, #0
	bl GhiAppendDataToBuffer
_022FE0BC:
	ldr r1, _022FE19C ; =ov00_0231AB3C
	mov r0, r4
	mov r2, #2
	bl GhiAppendDataToBuffer
	ldr r0, [r5, #0x194]
	cmp r0, #0
	beq _022FE110
	ldr r1, [r4, #4]
	ldr r2, [r4, #0xc]
	add r0, r5, #0x54
	bl GhiEncryptDataToBuffer
	cmp r0, #0
	bne _022FE108
	mov r0, #1
	str r0, [r5, #0x120]
	mov r0, #0x11
	add sp, sp, #0x10
	str r0, [r5, #0x3c]
	ldmia sp!, {r3, r4, r5, pc}
_022FE108:
	mov r0, r4
	bl GhiResetBuffer
_022FE110:
	mov r0, r5
	bl GhiSendBufferedData
	cmp r0, #0
	addeq sp, sp, #0x10
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r5, #0x64]
	ldr r0, [r5, #0x60]
	cmp r1, r0
	addlt sp, sp, #0x10
	ldmltia sp!, {r3, r4, r5, pc}
	add r0, r5, #0x54
	bl GhiResetBuffer
	ldr r0, [r5, #0x160]
	cmp r0, #0
	beq _022FE160
	ldr r0, [r5, #0x180]
	cmp r0, #0
	moveq r0, #6
	streq r0, [r5, #0x10]
	beq _022FE168
_022FE160:
	mov r0, #7
	str r0, [r5, #0x10]
_022FE168:
	mov r1, #0
	mov r0, r5
	mov r2, r1
	bl GhiCallProgressCallback
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022FE180: .word ov00_0231AB08
_022FE184: .word ov00_0231AB10
_022FE188: .word ov00_0231AB18
_022FE18C: .word ov00_023289AC
_022FE190: .word ov00_0231AB20
_022FE194: .word ov00_0231AB2C
_022FE198: .word ov00_0231AB34
_022FE19C: .word ov00_0231AB3C
_022FE1A0: .word ov00_0231AB40
_022FE1A4: .word ov00_0231AB4C
_022FE1A8: .word ov00_0231AB5C
_022FE1AC: .word ov00_0231AB68
_022FE1B0: .word ov00_0231AB74
_022FE1B4: .word ov00_0231AB7C
_022FE1B8: .word ov00_0231AB80
_022FE1BC: .word ov00_0231AB90
	arm_func_end GhiDoSendingRequest

	arm_func_start GhiDoPosting
GhiDoPosting: ; 0x022FE1C0
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r4, r0
	ldr r6, [r4, #0x16c]
	bl GhiPostDoPosting
	movs r5, r0
	bne _022FE23C
	mov r1, #0
	mov r0, r4
	str r1, [sp]
	bl GhiPostCleanupState
	mov r2, #0
	ldr r0, [r4, #0x4c]
	add r1, sp, #0
	mov r3, r2
	bl GSISocketSelect
	cmp r0, #1
	addne sp, sp, #4
	ldmneia sp!, {r3, r4, r5, r6, pc}
	ldr r0, [sp]
	cmp r0, #0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	mov r1, #0
	mov r3, #8
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
_022FE23C:
	cmp r5, #3
	moveq r0, #0
	addeq sp, sp, #4
	streq r0, [r4, #0x17c]
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r0, [r4, #0x16c]
	cmp r6, r0
	beq _022FE264
	mov r0, r4
	bl GhiCallPostCallback
_022FE264:
	cmp r5, #1
	addne sp, sp, #4
	ldmneia sp!, {r3, r4, r5, r6, pc}
	mov r0, r4
	bl GhiPostCleanupState
	mov r3, #1
	mov r1, #0
	str r3, [r4, #0x180]
	mov r3, #7
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end GhiDoPosting

	arm_func_start GhiDoWaiting
GhiDoWaiting: ; 0x022FE2A0
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	mov r4, r0
	ldr r0, [r4, #0x4c]
	add r1, sp, #4
	add r3, sp, #0
	mov r2, #0
	bl GSISocketSelect
	mvn r1, #0
	cmp r0, r1
	beq _022FE2E0
	cmp r0, #1
	bne _022FE314
	ldr r1, [sp]
	cmp r1, #0
	beq _022FE314
_022FE2E0:
	mov r1, #1
	mov r2, #5
	str r1, [r4, #0x120]
	sub r1, r2, #6
	cmp r0, r1
	str r2, [r4, #0x3c]
	movne r0, #0
	bne _022FE308
	ldr r0, [r4, #0x4c]
	bl GOAGetLastError
_022FE308:
	add sp, sp, #8
	str r0, [r4, #0x50]
	ldmia sp!, {r4, pc}
_022FE314:
	cmp r0, #1
	addne sp, sp, #8
	ldmneia sp!, {r4, pc}
	ldr r0, [sp, #4]
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, pc}
	mov r1, #0
	mov r3, #8
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	arm_func_end GhiDoWaiting

	arm_func_start GhiParseStatus
GhiParseStatus: ; 0x022FE350
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x18
	add r2, sp, #0xc
	str r2, [sp]
	add r1, sp, #8
	str r1, [sp, #4]
	mov r4, r0
	ldr r0, [r4, #0xa0]
	ldr r1, _022FE444 ; =ov00_0231ABA0
	add r2, sp, #0x14
	add r3, sp, #0x10
	bl STD_TSScanf
	cmp r0, #3
	bne _022FE3A4
	ldr r6, [sp, #0x14]
	cmp r6, #1
	ldrge r0, [sp, #0xc]
	cmpge r0, #0x64
	blt _022FE3A4
	cmp r0, #0x258
	blt _022FE3C0
_022FE3A4:
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #7
	str r0, [r4, #0x3c]
	add sp, sp, #0x18
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022FE3C0:
	mov r3, #0
	ldr lr, [sp, #8]
	mov ip, #1
	ldr r1, _022FE448 ; =_020AEDB0
	mov r2, r3
	b _022FE3E0
_022FE3D8:
	add lr, lr, #1
	str lr, [sp, #8]
_022FE3E0:
	ldr r0, [r4, #0xa0]
	ldrsb r0, [r0, lr]
	cmp r0, #0
	beq _022FE41C
	mov r5, ip
	blt _022FE400
	cmp r0, #0x80
	movlt r5, r3
_022FE400:
	cmp r5, #0
	movne r0, r2
	moveq r0, r0, lsl #1
	ldreqh r0, [r1, r0]
	andeq r0, r0, #0x100
	cmp r0, #0
	bne _022FE3D8
_022FE41C:
	str r6, [r4, #0x10c]
	ldr r1, [sp, #0x10]
	mov r0, #1
	str r1, [r4, #0x110]
	ldr r1, [sp, #0xc]
	str r1, [r4, #0x114]
	ldr r1, [sp, #8]
	str r1, [r4, #0x118]
	add sp, sp, #0x18
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022FE444: .word ov00_0231ABA0
_022FE448: .word _020AEDB0
	arm_func_end GhiParseStatus

	arm_func_start GhiDoReceivingStatus
GhiDoReceivingStatus: ; 0x022FE44C
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #4
	sub sp, sp, #0x400
	mov r3, #0x400
	add r1, sp, #4
	add r2, sp, #0
	mov r4, r0
	str r3, [sp]
	bl GhiDoReceive
	mov r5, r0
	cmp r5, #3
	cmpne r5, #1
	addeq sp, sp, #4
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, r5, pc}
	cmp r5, #0
	bne _022FE504
	ldr r0, [r4, #0x194]
	add r1, sp, #4
	cmp r0, #0
	beq _022FE4E8
	ldr r2, [sp]
	add r0, r4, #0xc0
	bl GhiAppendDataToBuffer
	cmp r0, #0
	addeq sp, sp, #4
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, r5, pc}
	mov r0, r4
	bl GhiDecryptReceivedData
	cmp r0, #0
	bne _022FE504
	mov r0, #1
	add sp, sp, #4
	str r0, [r4, #0x120]
	mov r0, #0x11
	add sp, sp, #0x400
	str r0, [r4, #0x3c]
	ldmia sp!, {r4, r5, pc}
_022FE4E8:
	ldr r2, [sp]
	add r0, r4, #0x9c
	bl GhiAppendDataToBuffer
	cmp r0, #0
	addeq sp, sp, #4
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, r5, pc}
_022FE504:
	ldr r0, [r4, #0xa0]
	ldr r1, _022FE5F0 ; =ov00_0231AB3C
	bl strstr
	cmp r0, #0
	beq _022FE5B8
	mov r1, #0
	strb r1, [r0]
	ldr r1, [r4, #0xa0]
	sub r5, r0, r1
	mov r0, r4
	bl GhiParseStatus
	cmp r0, #0
	addeq sp, sp, #4
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, r5, pc}
	add r0, r5, #2
	str r0, [r4, #0x11c]
	ldr r0, [r4, #0x114]
	cmp r0, #0x64
	bne _022FE594
	ldr r0, [r4, #0x17c]
	cmp r0, #0
	beq _022FE594
	mov r1, #0
	add r0, r4, #0x9c
	str r1, [r4, #0x17c]
	bl GhiResetBuffer
	mov r1, #0
	mov r3, #6
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	add sp, sp, #4
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, pc}
_022FE594:
	mov r1, #0
	mov r3, #9
	mov r0, r4
	mov r2, r1
	str r3, [r4, #0x10]
	bl GhiCallProgressCallback
	add sp, sp, #4
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, pc}
_022FE5B8:
	cmp r5, #2
	addne sp, sp, #4
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, pc}
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #7
	str r0, [r4, #0x3c]
	ldr r0, [r4, #0x4c]
	bl GOAGetLastError
	str r0, [r4, #0x50]
	add sp, sp, #4
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_022FE5F0: .word ov00_0231AB3C
	arm_func_end GhiDoReceivingStatus

	arm_func_start GhiDeliverIncomingFileData
GhiDeliverIncomingFileData: ; 0x022FE5F4
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x124]
	mov ip, #0
	add r3, r0, r2
	str r3, [r4, #0x124]
	ldr r0, [r4, #0x128]
	mov lr, ip
	cmp r3, r0
	beq _022FE628
	ldr r0, [r4, #0x154]
	cmp r0, #0
	beq _022FE630
_022FE628:
	mov r0, #1
	str r0, [r4, #0x120]
_022FE630:
	ldr r0, [r4, #0xc]
	cmp r0, #0
	bne _022FE65C
	add r0, r4, #0xe4
	bl GhiAppendDataToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr ip, [r4, #0xe8]
	ldr lr, [r4, #0xf0]
	b _022FE69C
_022FE65C:
	cmp r0, #1
	bne _022FE690
	cmp r2, #0
	beq _022FE684
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #0xd
	str r0, [r4, #0x3c]
	mov r0, #0
	ldmia sp!, {r4, pc}
_022FE684:
	mov ip, r1
	mov lr, r2
	b _022FE69C
_022FE690:
	cmp r0, #2
	moveq ip, r1
	moveq lr, r2
_022FE69C:
	mov r0, r4
	mov r1, ip
	mov r2, lr
	bl GhiCallProgressCallback
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end GhiDeliverIncomingFileData

	arm_func_start GhiParseChunkSize
GhiParseChunkSize: ; 0x022FE6B4
	stmdb sp!, {r3, lr}
	ldr r1, _022FE6D8 ; =ov00_0231ABB0
	add r2, sp, #0
	add r0, r0, #0x138
	bl STD_TSScanf
	cmp r0, #1
	mvnne r0, #0
	ldreq r0, [sp]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FE6D8: .word ov00_0231ABB0
	arm_func_end GhiParseChunkSize

	arm_func_start GhiAppendToChunkHeaderBuffer
GhiAppendToChunkHeaderBuffer: ; 0x022FE6DC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	cmp r2, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r3, [r5, #0x144]
	cmp r3, #0xa
	ldmgeia sp!, {r3, r4, r5, pc}
	rsb r4, r3, #0xa
	cmp r4, r2
	movge r4, r2
	add r0, r5, #0x138
	mov r2, r4
	add r0, r0, r3
	bl memcpy
	ldr r0, [r5, #0x144]
	mov r1, #0
	add r0, r0, r4
	str r0, [r5, #0x144]
	add r0, r5, r0
	strb r1, [r0, #0x138]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GhiAppendToChunkHeaderBuffer

	arm_func_start GhiProcessIncomingFileData
GhiProcessIncomingFileData: ; 0x022FE730
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r6, r0
	ldr r3, [r6, #0x134]
	mov r5, r1
	mov r4, r2
	cmp r3, #0
	beq _022FE8B0
	cmp r4, #0
	ble _022FE8A8
	mov r8, #0
	mov fp, #1
	mov sb, #3
	mvn r7, #0
_022FE764:
	ldr r0, [r6, #0x14c]
	cmp r0, #0
	bne _022FE7F8
	mov r0, r5
	mov r1, #0xa
	bl strchr
	movs sl, r0
	beq _022FE7E0
	mov r0, r6
	mov r1, r5
	sub r2, sl, r5
	bl GhiAppendToChunkHeaderBuffer
	add r1, sl, #1
	sub r2, r1, r5
	mov r0, r6
	sub r4, r4, r2
	mov r5, r1
	bl GhiParseChunkSize
	str r0, [r6, #0x148]
	cmp r0, r7
	bne _022FE7D0
	mov r0, #1
	str r0, [r6, #0x120]
	mov r0, #7
	str r0, [r6, #0x3c]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FE7D0:
	cmp r0, #0
	streq sb, [r6, #0x14c]
	strne fp, [r6, #0x14c]
	b _022FE8A0
_022FE7E0:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl GhiAppendToChunkHeaderBuffer
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FE7F8:
	cmp r0, #1
	bne _022FE848
	ldr sl, [r6, #0x148]
	mov r0, r6
	cmp sl, r4
	movge sl, r4
	mov r1, r5
	mov r2, sl
	bl GhiDeliverIncomingFileData
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r6, #0x148]
	add r5, r5, sl
	subs r0, r0, sl
	str r0, [r6, #0x148]
	moveq r0, #2
	sub r4, r4, sl
	streq r0, [r6, #0x14c]
	b _022FE8A0
_022FE848:
	cmp r0, #2
	bne _022FE88C
	mov r0, r5
	mov r1, #0xa
	bl strchr
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	strb r8, [r6, #0x138]
	str r8, [r6, #0x144]
	add r0, r0, #1
	sub r1, r0, r5
	str r8, [r6, #0x148]
	mov r5, r0
	str r8, [r6, #0x14c]
	sub r4, r4, r1
	b _022FE8A0
_022FE88C:
	cmp r0, #3
	moveq r0, #1
	streq r0, [r6, #0x120]
	movne r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FE8A0:
	cmp r4, #0
	bgt _022FE764
_022FE8A8:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FE8B0:
	bl GhiDeliverIncomingFileData
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GhiProcessIncomingFileData

	arm_func_start GhiDoReceivingHeaders
GhiDoReceivingHeaders: ; 0x022FE8B8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	mov sl, r0
	mov r0, #0x1000
	mov r7, #1
	bl gsimalloc
	str r0, [sp, #4]
	cmp r0, #0
	bne _022FE8F0
	mov r0, r7
	str r0, [sl, #0x120]
	add sp, sp, #0x18
	str r0, [sl, #0x3c]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022FE8F0:
	ldr r1, [sp, #4]
	mov r3, #0x1000
	add r2, sp, #8
	mov r0, sl
	str r3, [sp, #8]
	bl GhiDoReceive
	mov r6, r0
	cmp r6, #3
	cmpne r6, #1
	beq _022FEDA0
	cmp r6, #0
	bne _022FE980
	ldr r0, [sl, #0x194]
	cmp r0, #0
	beq _022FE968
	ldr r2, [sp, #8]
	ldr r1, [sp, #4]
	add r0, sl, #0xc0
	bl GhiAppendDataToBuffer
	cmp r0, #0
	beq _022FEDA0
	mov r0, sl
	bl GhiDecryptReceivedData
	cmp r0, #0
	bne _022FE980
	mov r0, r7
	str r0, [sl, #0x120]
	mov r0, #0x11
	str r0, [sl, #0x3c]
	b _022FEDA0
_022FE968:
	ldr r2, [sp, #8]
	ldr r1, [sp, #4]
	add r0, sl, #0x9c
	bl GhiAppendDataToBuffer
	cmp r0, #0
	beq _022FEDA0
_022FE980:
	ldr r1, [sl, #0x114]
	ldr r2, _022FEDB0 ; =0x51EB851F
	mov r0, r1, lsr #0x1f
	smull r1, r3, r2, r1
	add r3, r0, r3, asr #5
	cmp r3, #1
	ldr r5, [sl, #0xa0]
	ldr r4, [sl, #0x11c]
	bne _022FE9E0
	ldr r1, _022FEDB4 ; =ov00_0231AB3C
	add r0, r5, r4
	mov r2, #2
	bl strncmp
	cmp r0, #0
	beq _022FE9D4
	ldr r1, _022FEDB8 ; =ov00_0231ABB4
	add r0, r5, r4
	mov r2, #2
	bl strncmp
	cmp r0, #0
	bne _022FE9E0
_022FE9D4:
	add r0, r5, r4
	mov r7, #0
	b _022FE9EC
_022FE9E0:
	ldr r1, _022FEDBC ; =ov00_0231ABB8
	add r0, r5, r4
	bl strstr
_022FE9EC:
	cmp r0, #0
	bne _022FEA00
	ldr r1, _022FEDB8 ; =ov00_0231ABB4
	add r0, r5, r4
	bl strstr
_022FEA00:
	cmp r0, #0
	beq _022FED7C
	cmp r7, #1
	addeq r0, r0, #2
	mov r1, #0
	strb r1, [r0]
	ldr r1, [sl, #0xa0]
	add r6, r0, #2
	sub r0, r0, r1
	ldr r7, [sl, #0xa8]
	add r0, r0, #1
	str r0, [sl, #0xa8]
	str r0, [sl, #0xac]
	ldr r2, [sl, #0x114]
	sub r1, r6, r1
	ldr r3, _022FEDB0 ; =0x51EB851F
	mov r0, r2, lsr #0x1f
	smull r2, r8, r3, r2
	add r8, r0, r8, asr #5
	cmp r8, #1
	sub r7, r7, r1
	bne _022FEAC4
	cmp r7, #0
	beq _022FEA78
	ldr r0, [sl, #0xa0]
	mov r1, r6
	add r2, r7, #1
	bl memmove
	str r7, [sl, #0xa8]
	b _022FEA80
_022FEA78:
	add r0, sl, #0x9c
	bl GhiResetBuffer
_022FEA80:
	ldr r0, [sl, #0x17c]
	cmp r0, #0
	beq _022FEAA8
	mov r1, #0
	mov r0, sl
	mov r2, r1
	str r1, [sl, #0x17c]
	mov r3, #6
	str r3, [sl, #0x10]
	bl GhiCallProgressCallback
_022FEAA8:
	mov r1, #0
	mov r3, #8
	mov r0, sl
	mov r2, r1
	str r3, [sl, #0x10]
	bl GhiCallProgressCallback
	b _022FEDA0
_022FEAC4:
	cmp r8, #3
	bne _022FEC14
	ldr r0, [sl, #0x130]
	cmp r0, #0xa
	ble _022FEAEC
	mov r0, #1
	str r0, [sl, #0x120]
	mov r0, #0xb
	str r0, [sl, #0x3c]
	b _022FEDA0
_022FEAEC:
	ldr r1, _022FEDC0 ; =ov00_0231ABC0
	add r0, r5, r4
	bl strstr
	cmp r0, #0
	beq _022FEC14
	add r4, r0, #9
	ldr r1, _022FEDC4 ; =_020AEDB0
	mov r2, #0
	b _022FEB14
_022FEB10:
	add r4, r4, #1
_022FEB14:
	ldrsb r0, [r4]
	cmp r0, #0
	blt _022FEB28
	cmp r0, #0x80
	blt _022FEB30
_022FEB28:
	mov r0, r2
	b _022FEB3C
_022FEB30:
	mov r0, r0, lsl #1
	ldrh r0, [r1, r0]
	and r0, r0, #0x100
_022FEB3C:
	cmp r0, #0
	bne _022FEB10
	mov r3, r4
	ldr r1, _022FEDC4 ; =_020AEDB0
	mov r2, #0
	b _022FEB58
_022FEB54:
	add r3, r3, #1
_022FEB58:
	ldrsb r0, [r3]
	cmp r0, #0
	beq _022FEB8C
	blt _022FEB70
	cmp r0, #0x80
	blt _022FEB78
_022FEB70:
	mov r0, r2
	b _022FEB84
_022FEB78:
	mov r0, r0, lsl #1
	ldrh r0, [r1, r0]
	and r0, r0, #0x100
_022FEB84:
	cmp r0, #0
	beq _022FEB54
_022FEB8C:
	mov r0, #0
	strb r0, [r3]
	ldrsb r0, [r4]
	cmp r0, #0x2f
	bne _022FEBF0
	ldr r0, [sl, #0x18]
	bl strlen
	mov r5, r0
	mov r0, r4
	bl strlen
	add r1, r5, #0xe
	add r0, r1, r0
	bl gsimalloc
	str r0, [sl, #0x12c]
	cmp r0, #0
	moveq r0, #1
	streq r0, [sl, #0x120]
	streq r0, [sl, #0x3c]
	str r4, [sp]
	ldrh r3, [sl, #0x20]
	ldr r0, [sl, #0x12c]
	ldr r2, [sl, #0x18]
	ldr r1, _022FEDC8 ; =ov00_0231ABCC
	bl OS_SPrintf
	b _022FEDA0
_022FEBF0:
	mov r0, r4
	bl goastrdup
	str r0, [sl, #0x12c]
	cmp r0, #0
	bne _022FEDA0
	mov r0, #1
	str r0, [sl, #0x120]
	str r0, [sl, #0x3c]
	b _022FEDA0
_022FEC14:
	ldr r1, _022FEDCC ; =ov00_0231ABDC
	add r0, r5, r4
	bl strstr
	movs fp, r0
	beq _022FECEC
	ldr r8, _022FEDD0 ; =ov00_023184AC
	add r1, sp, #0xc
	mov r3, #5
_022FEC34:
	ldrb r2, [r8]
	ldrb r0, [r8, #1]
	add r8, r8, #2
	strb r2, [r1]
	strb r0, [r1, #1]
	add r1, r1, #2
	subs r3, r3, #1
	bne _022FEC34
	ldrb r2, [r8]
	add r8, fp, #0x10
	add r0, sp, #0xc
	mov sb, r8
	strb r2, [r1]
	bl strlen
	b _022FEC74
_022FEC70:
	add sb, sb, #1
_022FEC74:
	cmp sb, #0
	ldrnesb r1, [sb]
	cmpne r1, #0
	cmpne r1, #0xa
	cmpne r1, #0xd
	cmpne r1, #0x20
	bne _022FEC70
	sub r2, sb, r8
	cmp r2, r0
	ble _022FECB0
	mov r0, #1
	str r0, [sl, #0x120]
	mov r0, #0x10
	str r0, [sl, #0x3c]
	b _022FEDA0
_022FECB0:
	cmp r0, r2
	bne _022FECE0
	add r1, sp, #0xc
	mov r0, r8
	bl strncmp
	cmp r0, #0
	blt _022FECE0
	mov r0, #1
	str r0, [sl, #0x120]
	mov r0, #0x10
	str r0, [sl, #0x3c]
	b _022FEDA0
_022FECE0:
	mov r0, r8
	bl atoi
	str r0, [sl, #0x128]
_022FECEC:
	ldr r1, _022FEDD4 ; =ov00_0231ABEC
	add r0, r5, r4
	bl strstr
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	str r0, [sl, #0x134]
	cmp r0, #0
	beq _022FED24
	mov r0, #0
	strb r0, [sl, #0x138]
	str r0, [sl, #0x144]
	str r0, [sl, #0x148]
	str r0, [sl, #0x14c]
_022FED24:
	ldr r0, [sl, #0xc]
	sub r0, r0, #3
	cmp r0, #1
	movls r0, #1
	strls r0, [sl, #0x120]
	bls _022FEDA0
	mov r0, #0xa
	str r0, [sl, #0x10]
	cmp fp, #0
	beq _022FED60
	ldr r0, [sl, #0x128]
	cmp r0, #0
	moveq r0, #1
	streq r0, [sl, #0x120]
	beq _022FEDA0
_022FED60:
	cmp r7, #0
	ble _022FEDA0
	mov r0, sl
	mov r1, r6
	mov r2, r7
	bl GhiProcessIncomingFileData
	b _022FEDA0
_022FED7C:
	cmp r6, #2
	bne _022FEDA0
	mov r0, #1
	str r0, [sl, #0x120]
	mov r0, #7
	str r0, [sl, #0x3c]
	ldr r0, [sl, #0x4c]
	bl GOAGetLastError
	str r0, [sl, #0x50]
_022FEDA0:
	ldr r0, [sp, #4]
	bl gsifree
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022FEDB0: .word 0x51EB851F
_022FEDB4: .word ov00_0231AB3C
_022FEDB8: .word ov00_0231ABB4
_022FEDBC: .word ov00_0231ABB8
_022FEDC0: .word ov00_0231ABC0
_022FEDC4: .word _020AEDB0
_022FEDC8: .word ov00_0231ABCC
_022FEDCC: .word ov00_0231ABDC
_022FEDD0: .word ov00_023184AC
_022FEDD4: .word ov00_0231ABEC
	arm_func_end GhiDoReceivingHeaders

	arm_func_start GhiDoReceivingFile
GhiDoReceivingFile: ; 0x022FEDD8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov sb, r0
	bl current_time_gsi
	mov r7, r0
	mov r0, #0x2000
	mov r8, #0
	bl gsimalloc
	movs r6, r0
	bne _022FEE0C
	mov r0, #1
	str r0, [sb, #0x120]
	str r0, [sb, #0x3c]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022FEE0C:
	mov r5, #0x2000
	add r4, sp, #0
	b _022FEF04
_022FEE18:
	mov r0, sb
	mov r1, r6
	mov r2, r4
	str r5, [sp]
	bl GhiDoReceive
	cmp r0, #3
	cmpne r0, #1
	beq _022FEF1C
	cmp r0, #2
	bne _022FEE68
	mov r0, #1
	str r0, [sb, #0x120]
	ldr r1, [sb, #0x128]
	cmp r1, #0
	ble _022FEF1C
	ldr r0, [sb, #0x124]
	cmp r0, r1
	movlt r0, #0xf
	strlt r0, [sb, #0x3c]
	b _022FEF1C
_022FEE68:
	ldr r0, [sb, #0x194]
	cmp r0, #0
	beq _022FEEE4
	ldr r2, [sp]
	mov r1, r6
	add r0, sb, #0xc0
	bl GhiAppendDataToBuffer
	cmp r0, #0
	beq _022FEF1C
	ldr r1, [sb, #0xac]
	mov r0, sb
	str r1, [sb, #0xa8]
	bl GhiDecryptReceivedData
	cmp r0, #0
	bne _022FEEB8
	mov r0, #1
	str r0, [sb, #0x120]
	mov r0, #0x11
	str r0, [sb, #0x3c]
	b _022FEF1C
_022FEEB8:
	ldr r3, [sb, #0xac]
	ldr r0, [sb, #0xa8]
	subs r2, r0, r3
	beq _022FEEFC
	ldr r1, [sb, #0xa0]
	mov r0, sb
	add r1, r1, r3
	bl GhiProcessIncomingFileData
	cmp r0, #0
	beq _022FEF1C
	b _022FEEFC
_022FEEE4:
	ldr r2, [sp]
	mov r0, sb
	mov r1, r6
	bl GhiProcessIncomingFileData
	cmp r0, #0
	beq _022FEF1C
_022FEEFC:
	bl current_time_gsi
	sub r8, r0, r7
_022FEF04:
	ldr r0, [sb, #0x120]
	cmp r0, #0
	bne _022FEF1C
	ldr r0, [sb, #0x184]
	cmp r8, r0
	blo _022FEE18
_022FEF1C:
	mov r0, r6
	bl gsifree
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end GhiDoReceivingFile

	arm_func_start GpInitialize
GpInitialize: ; 0x022FEF28
	stmdb sp!, {r3, lr}
	ldr ip, _022FEF54 ; =ov00_02328800
	ldr ip, [ip]
	cmp ip, #1
	movne r0, #2
	ldmneia sp!, {r3, pc}
	cmp r0, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	bl GpiInitialize
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FEF54: .word ov00_02328800
	arm_func_end GpInitialize

	arm_func_start gpDestroy
gpDestroy: ; 0x022FEF58
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldrne r1, [r0]
	cmpne r1, #0
	ldmeqia sp!, {r3, pc}
	bl GpiDestroy
	ldmia sp!, {r3, pc}
	arm_func_end gpDestroy

	arm_func_start gpProcess
gpProcess: ; 0x022FEF74
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldrne r1, [r0]
	cmpne r1, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	ldr r1, [r1, #0x108]
	cmp r1, #0
	movne r0, #0
	ldmneia sp!, {r3, pc}
	mov r1, #0
	bl GpiProcess
	ldmia sp!, {r3, pc}
	arm_func_end gpProcess

	arm_func_start GpSetCallback
GpSetCallback: ; 0x022FEFA8
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldrne ip, [r0]
	cmpne ip, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	cmp r1, #0
	blt _022FEFD0
	cmp r1, #9
	blt _022FEFE0
_022FEFD0:
	ldr r1, _022FEFF4 ; =ov00_0231AC08
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, pc}
_022FEFE0:
	add r0, ip, r1, lsl #3
	str r2, [r0, #0x1a8]
	str r3, [r0, #0x1ac]
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FEFF4: .word ov00_0231AC08
	arm_func_end GpSetCallback

	arm_func_start GpConnectPreAuthenticatedA
GpConnectPreAuthenticatedA: ; 0x022FEFF8
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x44
	movs lr, r0
	ldrne ip, [lr]
	cmpne ip, #0
	addeq sp, sp, #0x44
	moveq r0, #2
	ldmeqia sp!, {r3, r4, pc}
	cmp r1, #0
	ldrnesb r4, [r1]
	cmpne r4, #0
	addeq sp, sp, #0x44
	moveq r0, #2
	ldmeqia sp!, {r3, r4, pc}
	cmp r2, #0
	ldrnesb r4, [r2]
	cmpne r4, #0
	addeq sp, sp, #0x44
	moveq r0, #2
	ldmeqia sp!, {r3, r4, pc}
	ldr r4, [sp, #0x54]
	cmp r4, #0
	bne _022FF068
	ldr r1, _022FF0F4 ; =ov00_0231AC18
	bl gpiSetErrorString
	add sp, sp, #0x44
	mov r0, #2
	ldmia sp!, {r3, r4, pc}
_022FF068:
	ldr ip, [ip, #0x108]
	cmp ip, #0
	beq _022FF0B0
	add r3, sp, #0x24
	mov r0, #0
	mov r2, r3
	mov r1, r0
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2, {r0, r1}
	ldr r2, [sp, #0x58]
	mov r0, lr
	mov r1, r3
	blx r4
	add sp, sp, #0x44
	mov r0, #0
	ldmia sp!, {r3, r4, pc}
_022FF0B0:
	ldr lr, _022FF0F8 ; =ov00_0231AC28
	mov ip, #0
	str lr, [sp]
	stmib sp, {r1, r2, ip}
	str r3, [sp, #0x10]
	str ip, [sp, #0x14]
	ldr r1, [sp, #0x50]
	ldr ip, [sp, #0x58]
	str r1, [sp, #0x18]
	str r4, [sp, #0x1c]
	mov r1, lr
	mov r2, lr
	mov r3, lr
	str ip, [sp, #0x20]
	bl GpiConnect
	add sp, sp, #0x44
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022FF0F4: .word ov00_0231AC18
_022FF0F8: .word ov00_0231AC28
	arm_func_end GpConnectPreAuthenticatedA

	arm_func_start gpDisconnect
gpDisconnect: ; 0x022FF0FC
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldrne r1, [r4]
	cmpne r1, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r1, #0x108]
	cmp r1, #0
	ldmneia sp!, {r4, pc}
	mov r1, #1
	bl GpiDisconnect
	mov r0, r4
	bl GpiReset
	ldmia sp!, {r4, pc}
	arm_func_end gpDisconnect

	arm_func_start GpProfileSearchA
GpProfileSearchA: ; 0x022FF130
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x2c
	cmp r0, #0
	ldrne r4, [r0]
	cmpne r4, #0
	addeq sp, sp, #0x2c
	moveq r0, #2
	ldmeqia sp!, {r3, r4, pc}
	ldr ip, [sp, #0x48]
	cmp ip, #0
	bne _022FF170
	ldr r1, _022FF1F0 ; =ov00_0231AC18
	bl gpiSetErrorString
	add sp, sp, #0x2c
	mov r0, #2
	ldmia sp!, {r3, r4, pc}
_022FF170:
	ldr r4, [r4, #0x108]
	cmp r4, #0
	beq _022FF1B0
	add r1, sp, #0x1c
	mov r4, #0
	ldr r2, [sp, #0x4c]
	ldr r3, _022FF1F4 ; =0x00000601
	str r4, [r1, #8]
	str r4, [r1]
	str r4, [r1, #4]
	str r4, [r1, #0xc]
	str r3, [sp, #0x24]
	blx ip
	add sp, sp, #0x2c
	mov r0, r4
	ldmia sp!, {r3, r4, pc}
_022FF1B0:
	ldr r4, [sp, #0x38]
	ldr lr, [sp, #0x3c]
	str r4, [sp]
	ldr r4, [sp, #0x40]
	str lr, [sp, #4]
	str r4, [sp, #8]
	mov r4, #0
	ldr lr, [sp, #0x44]
	str r4, [sp, #0xc]
	str lr, [sp, #0x10]
	ldr lr, [sp, #0x4c]
	str ip, [sp, #0x14]
	str lr, [sp, #0x18]
	bl GpiProfileSearch
	add sp, sp, #0x2c
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022FF1F0: .word ov00_0231AC18
_022FF1F4: .word 0x00000601
	arm_func_end GpProfileSearchA

	arm_func_start GpGetInfo
GpGetInfo: ; 0x022FF1F8
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0x20c
	movs r5, r0
	ldrne r4, [r5]
	cmpne r4, #0
	cmpne r1, #0
	addeq sp, sp, #0x20c
	moveq r0, #2
	ldmeqia sp!, {r4, r5, pc}
	ldr lr, [sp, #0x218]
	cmp lr, #0
	bne _022FF23C
	ldr r1, _022FF2CC ; =ov00_0231AC18
	bl gpiSetErrorString
	add sp, sp, #0x20c
	mov r0, #2
	ldmia sp!, {r4, r5, pc}
_022FF23C:
	ldr ip, [r4, #0x108]
	cmp ip, #0
	beq _022FF294
	mov r0, #0
	add lr, sp, #8
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov ip, #0x10
_022FF260:
	stmia lr!, {r0, r1, r2, r3}
	stmia lr!, {r0, r1, r2, r3}
	subs ip, ip, #1
	bne _022FF260
	ldr r2, [sp, #0x21c]
	str r0, [lr]
	ldr r3, [sp, #0x218]
	add r1, sp, #8
	mov r0, r5
	blx r3
	add sp, sp, #0x20c
	mov r0, #0
	ldmia sp!, {r4, r5, pc}
_022FF294:
	ldr ip, [r4, #0x1f4]
	cmp ip, #4
	bne _022FF2B4
	ldr r1, _022FF2D0 ; =ov00_0231AC2C
	bl gpiSetErrorString
	add sp, sp, #0x20c
	mov r0, #2
	ldmia sp!, {r4, r5, pc}
_022FF2B4:
	ldr ip, [sp, #0x21c]
	str lr, [sp]
	str ip, [sp, #4]
	bl GpiGetInfo
	add sp, sp, #0x20c
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_022FF2CC: .word ov00_0231AC18
_022FF2D0: .word ov00_0231AC2C
	arm_func_end GpGetInfo

	arm_func_start GpGetInfoNoWait
GpGetInfoNoWait: ; 0x022FF2D4
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldrne ip, [r0]
	cmpne ip, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	ldr r3, [ip, #0x108]
	cmp r3, #0
	movne r0, #0
	ldmneia sp!, {r3, pc}
	ldr r3, [ip, #0x1f4]
	cmp r3, #4
	bne _022FF318
	ldr r1, _022FF320 ; =ov00_0231AC2C
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, pc}
_022FF318:
	bl GpiSetInfos
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FF320: .word ov00_0231AC2C
	arm_func_end GpGetInfoNoWait

	arm_func_start GpSendBuddyRequestA
GpSendBuddyRequestA: ; 0x022FF324
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	sub sp, sp, #0x400
	movs r6, r0
	ldrne r4, [r6]
	mov r5, r1
	cmpne r4, #0
	addeq sp, sp, #4
	addeq sp, sp, #0x400
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r1, [r4, #0x108]
	cmp r1, #0
	addne sp, sp, #4
	addne sp, sp, #0x400
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, pc}
	ldr r1, [r4, #0x1f4]
	cmp r1, #4
	bne _022FF38C
	ldr r1, _022FF478 ; =ov00_0231AC2C
	bl gpiSetErrorString
	add sp, sp, #4
	add sp, sp, #0x400
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, pc}
_022FF38C:
	cmp r2, #0
	bne _022FF3AC
	ldr r1, _022FF47C ; =ov00_0231AC5C
	bl gpiSetErrorString
	add sp, sp, #4
	add sp, sp, #0x400
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, pc}
_022FF3AC:
	mov r1, r2
	ldr r2, _022FF480 ; =0x00000401
	add r0, sp, #0
	bl strzcpy_gsi
	ldrsb r0, [sp]
	cmp r0, #0
	beq _022FF3E8
	add r2, sp, #0
	mov r1, #0x2f
_022FF3D0:
	ldrsb r0, [r2]
	cmp r0, #0x5c
	streqb r1, [r2]
	ldrsb r0, [r2, #1]!
	cmp r0, #0
	bne _022FF3D0
_022FF3E8:
	ldr r2, _022FF484 ; =ov00_0231AC6C
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _022FF488 ; =ov00_0231AC78
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _022FF48C ; =ov00_0231AC84
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r2, r5
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _022FF490 ; =ov00_0231AC94
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	add r2, sp, #0
	bl gpiAppendStringToBuffer
	ldr r2, _022FF494 ; =ov00_0231ACA0
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, #0
	add sp, sp, #4
	add sp, sp, #0x400
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_022FF478: .word ov00_0231AC2C
_022FF47C: .word ov00_0231AC5C
_022FF480: .word 0x00000401
_022FF484: .word ov00_0231AC6C
_022FF488: .word ov00_0231AC78
_022FF48C: .word ov00_0231AC84
_022FF490: .word ov00_0231AC94
_022FF494: .word ov00_0231ACA0
	arm_func_end GpSendBuddyRequestA

	arm_func_start GpAuthBuddyRequest
GpAuthBuddyRequest: ; 0x022FF498
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldrne r3, [r0]
	cmpne r3, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	ldr r2, [r3, #0x108]
	cmp r2, #0
	movne r0, #0
	ldmneia sp!, {r3, pc}
	ldr r2, [r3, #0x1f4]
	cmp r2, #4
	bne _022FF4DC
	ldr r1, _022FF4E4 ; =ov00_0231AC2C
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, pc}
_022FF4DC:
	bl GpiAuthBuddyRequest
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FF4E4: .word ov00_0231AC2C
	arm_func_end GpAuthBuddyRequest

	arm_func_start GpDenyBuddyRequest
GpDenyBuddyRequest: ; 0x022FF4E8
	stmdb sp!, {r3, r4, r5, lr}
	movs r4, r0
	ldrne r5, [r4]
	cmpne r5, #0
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r2, [r5, #0x108]
	cmp r2, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r2, [r5, #0x1f4]
	cmp r2, #4
	bne _022FF52C
	ldr r1, _022FF5A4 ; =ov00_0231AC2C
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, r4, r5, pc}
_022FF52C:
	add r2, sp, #0
	bl GpiGetProfile
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [sp]
	ldr r0, [r1, #0x18]
	sub r0, r0, #1
	str r0, [r1, #0x18]
	ldr r0, [r5, #0x100]
	cmp r0, #0
	bne _022FF59C
	ldr r1, [sp]
	ldr r0, [r1, #0x18]
	cmp r0, #0
	bgt _022FF59C
	ldr r0, [r1, #0x14]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x14]
	ldr r0, [sp]
	bl GpiCanFreeProfile
	cmp r0, #0
	beq _022FF59C
	ldr r1, [sp]
	mov r0, r4
	bl GpiRemoveProfile
_022FF59C:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022FF5A4: .word ov00_0231AC2C
	arm_func_end GpDenyBuddyRequest

	arm_func_start GpGetNumBuddies
GpGetNumBuddies: ; 0x022FF5A8
	cmp r0, #0
	ldrne r2, [r0]
	cmpne r2, #0
	moveq r0, #2
	bxeq lr
	ldr r0, [r2, #0x108]
	cmp r0, #0
	mov r0, #0
	strne r0, [r1]
	ldreq r2, [r2, #0x5d0]
	streq r2, [r1]
	bx lr
	arm_func_end GpGetNumBuddies

	arm_func_start GpGetBuddyStatus
GpGetBuddyStatus: ; 0x022FF5D8
	stmdb sp!, {r4, r5, r6, lr}
	movs r6, r0
	ldrne r3, [r6]
	mov r5, r2
	cmpne r3, #0
	moveq r0, #2
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r2, [r3, #0x108]
	cmp r2, #0
	beq _022FF618
	mov r0, r5
	mov r1, #0
	mov r2, #0x214
	bl memset
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022FF618:
	cmp r5, #0
	bne _022FF630
	ldr r1, _022FF760 ; =ov00_0231ACA8
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_022FF630:
	cmp r1, #0
	ldr r2, [r3, #0x5d0]
	blt _022FF644
	cmp r1, r2
	blt _022FF658
_022FF644:
	ldr r1, _022FF764 ; =ov00_0231ACB8
	mov r0, r6
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_022FF658:
	bl gpiFindBuddy
	movs r4, r0
	bne _022FF678
	ldr r1, _022FF764 ; =ov00_0231ACB8
	mov r0, r6
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_022FF678:
	ldr r0, [r4, #0xc]
	cmp r0, #0
	beq _022FF6D8
	ldr r0, [r0, #4]
	cmp r0, #0
	bne _022FF6D8
	ldr r1, [r4]
	mov r0, #0
	str r1, [r5]
	ldr r1, [r4, #0xc]
	ldr r1, [r1, #4]
	str r1, [r5, #4]
	strb r0, [r5, #8]
	strb r0, [r5, #0x108]
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x1c]
	str r0, [r5, #0x208]
	ldr r0, [r4, #0xc]
	ldrh r0, [r0, #0x20]
	str r0, [r5, #0x20c]
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x30]
	str r0, [r5, #0x210]
	b _022FF758
_022FF6D8:
	ldr r0, [r4]
	str r0, [r5]
	ldr r0, [r4, #8]
	ldr r0, [r0, #4]
	str r0, [r5, #4]
	ldr r0, [r4, #8]
	ldr r1, [r0, #8]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r5, #8]
	beq _022FF710
	add r0, r5, #8
	mov r2, #0x100
	bl strzcpy_gsi
_022FF710:
	ldr r0, [r4, #8]
	ldr r1, [r0, #0xc]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r5, #0x108]
	beq _022FF734
	add r0, r5, #0x108
	mov r2, #0x100
	bl strzcpy_gsi
_022FF734:
	ldr r0, [r4, #8]
	ldr r0, [r0, #0x10]
	str r0, [r5, #0x208]
	ldr r0, [r4, #8]
	ldrh r0, [r0, #0x14]
	str r0, [r5, #0x20c]
	ldr r0, [r4, #8]
	ldr r0, [r0, #0x18]
	str r0, [r5, #0x210]
_022FF758:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022FF760: .word ov00_0231ACA8
_022FF764: .word ov00_0231ACB8
	arm_func_end GpGetBuddyStatus

	arm_func_start GpGetBuddyIndex
GpGetBuddyIndex: ; 0x022FF768
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	movs r6, r0
	mov r4, r2
	ldrne r2, [r6]
	mov r5, r1
	cmpne r2, #0
	addeq sp, sp, #4
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r2, [r2, #0x108]
	cmp r2, #0
	movne r0, #0
	addne sp, sp, #4
	strne r0, [r4]
	ldmneia sp!, {r3, r4, r5, r6, pc}
	add r2, sp, #0
	bl GpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	ldrne r0, [r0, #8]
	cmpne r0, #0
	ldrne r0, [r0]
	strne r0, [r4]
	bne _022FF7FC
	add r2, sp, #0
	mov r0, r6
	mov r1, r5
	bl GpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	ldrne r0, [r0, #0xc]
	cmpne r0, #0
	ldrne r0, [r0]
	strne r0, [r4]
	mvneq r0, #0
	streq r0, [r4]
_022FF7FC:
	mov r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end GpGetBuddyIndex

	arm_func_start GpIsBuddy
GpIsBuddy: ; 0x022FF808
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	ldrne r2, [r5]
	mov r4, r1
	cmpne r2, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r2, [r2, #0x108]
	cmp r2, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	add r2, sp, #0
	bl GpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	ldrne r0, [r0, #8]
	cmpne r0, #0
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, pc}
	add r2, sp, #0
	mov r0, r5
	mov r1, r4
	bl GpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	ldrne r0, [r0, #0xc]
	cmpne r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GpIsBuddy

	arm_func_start GpDeleteBuddy
GpDeleteBuddy: ; 0x022FF880
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldrne r3, [r0]
	cmpne r3, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	ldr r2, [r3, #0x108]
	cmp r2, #0
	movne r0, #0
	ldmneia sp!, {r3, pc}
	ldr r2, [r3, #0x1f4]
	cmp r2, #4
	bne _022FF8C4
	ldr r1, _022FF8D8 ; =ov00_0231AC2C
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, pc}
_022FF8C4:
	mov r2, #1
	bl GpiDeleteBuddy
	cmp r0, #0
	moveq r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FF8D8: .word ov00_0231AC2C
	arm_func_end GpDeleteBuddy

	arm_func_start GpSetStatusA
GpSetStatusA: ; 0x022FF8DC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x200
	movs r7, r0
	ldrne r4, [r7]
	mov r6, r1
	cmpne r4, #0
	mov r5, r3
	addeq sp, sp, #0x200
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r4, #0x108]
	cmp r1, #0
	addne sp, sp, #0x200
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r4, #0x1f4]
	cmp r1, #4
	bne _022FF938
	ldr r1, _022FFAF0 ; =ov00_0231AC2C
	bl gpiSetErrorString
	add sp, sp, #0x200
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FF938:
	cmp r2, #0
	bne _022FF954
	ldr r1, _022FFAF4 ; =ov00_0231ACC8
	bl gpiSetErrorString
	add sp, sp, #0x200
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FF954:
	cmp r5, #0
	bne _022FF970
	ldr r1, _022FFAF8 ; =ov00_0231ACE0
	bl gpiSetErrorString
	add sp, sp, #0x200
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FF970:
	mov r1, r2
	add r0, sp, #0x100
	mov r2, #0x100
	bl strzcpy_gsi
	add r0, sp, #0x100
	ldrsb r0, [r0]
	cmp r0, #0
	beq _022FF9B0
	add r2, sp, #0x100
	mov r1, #0x2f
_022FF998:
	ldrsb r0, [r2]
	cmp r0, #0x5c
	streqb r1, [r2]
	ldrsb r0, [r2, #1]!
	cmp r0, #0
	bne _022FF998
_022FF9B0:
	add r0, sp, #0
	mov r1, r5
	mov r2, #0x100
	bl strzcpy_gsi
	ldrsb r0, [sp]
	cmp r0, #0
	beq _022FF9EC
	add r2, sp, #0
	mov r1, #0x2f
_022FF9D4:
	ldrsb r0, [r2]
	cmp r0, #0x5c
	streqb r1, [r2]
	ldrsb r0, [r2, #1]!
	cmp r0, #0
	bne _022FF9D4
_022FF9EC:
	ldr r0, [r4, #0x23c]
	cmp r6, r0
	bne _022FFA2C
	add r0, sp, #0x100
	add r1, r4, #0x3b8
	bl strcmp
	cmp r0, #0
	bne _022FFA2C
	add r1, r4, #0xb8
	add r0, sp, #0
	add r1, r1, #0x400
	bl strcmp
	cmp r0, #0
	addeq sp, sp, #0x200
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022FFA2C:
	add r1, sp, #0x100
	add r0, r4, #0x3b8
	mov r2, #0x100
	str r6, [r4, #0x23c]
	bl strzcpy_gsi
	add r0, r4, #0xb8
	add r1, sp, #0
	add r0, r0, #0x400
	mov r2, #0x100
	bl strzcpy_gsi
	ldr r2, _022FFAFC ; =ov00_0231ACF8
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r7
	mov r2, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _022FFB00 ; =ov00_0231AC78
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _022FFB04 ; =ov00_0231AD04
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r4, #0x210
	add r2, sp, #0x100
	bl gpiAppendStringToBuffer
	ldr r2, _022FFB08 ; =ov00_0231AD14
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r4, #0x210
	add r2, sp, #0
	bl gpiAppendStringToBuffer
	ldr r2, _022FFB0C ; =ov00_0231ACA0
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, #0
	add sp, sp, #0x200
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022FFAF0: .word ov00_0231AC2C
_022FFAF4: .word ov00_0231ACC8
_022FFAF8: .word ov00_0231ACE0
_022FFAFC: .word ov00_0231ACF8
_022FFB00: .word ov00_0231AC78
_022FFB04: .word ov00_0231AD04
_022FFB08: .word ov00_0231AD14
_022FFB0C: .word ov00_0231ACA0
	arm_func_end GpSetStatusA

	arm_func_start GpSendBuddyMessageA
GpSendBuddyMessageA: ; 0x022FFB10
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	cmp r0, #0
	ldrne ip, [r0]
	mov r3, r2
	cmpne ip, #0
	addeq sp, sp, #8
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	ldr r2, [ip, #0x108]
	cmp r2, #0
	addne sp, sp, #8
	movne r0, #0
	ldmneia sp!, {r3, pc}
	ldr r2, [ip, #0x1f4]
	cmp r2, #4
	bne _022FFB68
	ldr r1, _022FFBA0 ; =ov00_0231AC2C
	bl gpiSetErrorString
	add sp, sp, #8
	mov r0, #2
	ldmia sp!, {r3, pc}
_022FFB68:
	cmp r3, #0
	bne _022FFB84
	ldr r1, _022FFBA4 ; =ov00_0231AD20
	bl gpiSetErrorString
	add sp, sp, #8
	mov r0, #2
	ldmia sp!, {r3, pc}
_022FFB84:
	mov ip, #0
	str ip, [sp]
	mov r2, #1
	str ip, [sp, #4]
	bl GpiSendBuddyMessage
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FFBA0: .word ov00_0231AC2C
_022FFBA4: .word ov00_0231AD20
	arm_func_end GpSendBuddyMessageA

	arm_func_start GpGetReversBuddiesList
GpGetReversBuddiesList: ; 0x022FFBA8
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x14
	cmp r0, #0
	ldrne r4, [r0]
	cmpne r4, #0
	addeq sp, sp, #0x14
	moveq r0, #2
	ldmeqia sp!, {r3, r4, pc}
	ldr lr, [sp, #0x20]
	cmp lr, #0
	bne _022FFBE8
	ldr r1, _022FFC54 ; =ov00_0231AC18
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #2
	ldmia sp!, {r3, r4, pc}
_022FFBE8:
	ldr ip, [r4, #0x1f4]
	cmp ip, #4
	bne _022FFC08
	ldr r1, _022FFC58 ; =ov00_0231AC2C
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #2
	ldmia sp!, {r3, r4, pc}
_022FFC08:
	ldr ip, [r4, #0x108]
	cmp ip, #0
	beq _022FFC3C
	ldr r2, [sp, #0x24]
	add r1, sp, #8
	mov r3, #0
	str r3, [r1]
	str r3, [r1, #4]
	str r3, [r1, #8]
	blx lr
	add sp, sp, #0x14
	mov r0, #0
	ldmia sp!, {r3, r4, pc}
_022FFC3C:
	ldr ip, [sp, #0x24]
	str lr, [sp]
	str ip, [sp, #4]
	bl GpiOthersBuddyList
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022FFC54: .word ov00_0231AC18
_022FFC58: .word ov00_0231AC2C
	arm_func_end GpGetReversBuddiesList

	arm_func_start GpiInitialize
GpiInitialize: ; 0x022FFC5C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r4, #0
	str r4, [r7]
	ldr r0, _022FFD84 ; =0x00000634
	mov r6, r1
	mov r5, r2
	mov r4, r3
	bl gsimalloc
	str r0, [sp]
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r2, _022FFD84 ; =0x00000634
	mov r1, #0
	bl memset
	ldr r0, [sp]
	mov r3, #0
	strb r3, [r0]
	ldr r0, [sp]
	mov r2, #1
	str r3, [r0, #0x5b8]
	ldr r1, [sp]
	add r0, sp, #0
	str r2, [r1, #0x100]
	ldr r1, [sp]
	str r3, [r1, #0x104]
	ldr r1, [sp]
	str r3, [r1, #0x108]
	ldr r1, [sp]
	str r3, [r1, #0x10c]
	ldr r1, [sp]
	str r6, [r1, #0x608]
	ldr r1, [sp]
	str r5, [r1, #0x60c]
	ldr r1, [sp]
	str r4, [r1, #0x1a4]
	bl GpiInitProfiles
	cmp r0, #0
	bne _022FFD14
	ldr r0, [sp]
	bl gsifree
	mov r0, #0
	str r0, [sp]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FFD14:
	ldr r0, [sp]
	mov r2, #0
	str r2, [r0, #0x5c0]
	mov r1, r2
_022FFD24:
	ldr r0, [sp]
	add r0, r0, r2, lsl #3
	str r1, [r0, #0x1a8]
	ldr r0, [sp]
	add r0, r0, r2, lsl #3
	add r2, r2, #1
	str r1, [r0, #0x1ac]
	cmp r2, #9
	blt _022FFD24
	add r0, sp, #0
	bl GpiReset
	movs r4, r0
	beq _022FFD68
	add r0, sp, #0
	bl GpiDestroy
	mov r0, r4
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FFD68:
	bl SocketStartUp_Ghi
	bl current_time_gsi
	bl srand
	ldr r1, [sp]
	mov r0, #0
	str r1, [r7]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022FFD84: .word 0x00000634
	arm_func_end GpiInitialize

	arm_func_start GpiDestroy
GpiDestroy: ; 0x022FFD88
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r1, #1
	ldr r4, [r5]
	bl GpiDisconnect
	bl GsUdpEngineIsInitialized
	cmp r0, #0
	beq _022FFDCC
	add r0, r4, #0x220
	bl GsUdpEngineRemoveMsgHandler
	bl GsUdpEngineNoMoreMsgHandlers
	cmp r0, #0
	beq _022FFDCC
	bl GsUdpEngineNoApp
	cmp r0, #0
	beq _022FFDCC
	bl GsUdpEngineShutdown
_022FFDCC:
	mov r0, r5
	bl GpiStatusInfoKeysDestroy
	ldr r0, [r4, #0x5c8]
	bl TableFree_Gsi
	mov r0, r4
	bl gsifree
	mov r0, #0
	str r0, [r5]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GpiDestroy

	arm_func_start GpiResetProfile
GpiResetProfile: ; 0x022FFDF0
	mov r0, #0
	str r0, [r1, #8]
	str r0, [r1, #0xc]
	str r0, [r1, #0x14]
	str r0, [r1, #0x18]
	str r0, [r1, #0x1c]
	mov r0, #1
	bx lr
	arm_func_end GpiResetProfile

	arm_func_start GpiReset
GpiReset: ; 0x022FFE10
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	ldr r0, [r4]
	mov r2, #0
	str r0, [sp]
	strb r2, [r0, #0x110]
	ldr r0, [sp]
	sub r1, r2, #1
	strb r2, [r0, #0x12f]
	ldr r0, [sp]
	strb r2, [r0, #0x144]
	ldr r0, [sp]
	str r1, [r0, #0x1f0]
	ldr r0, [sp]
	str r2, [r0, #0x1f4]
	ldr r0, [sp]
	str r2, [r0, #0x200]
	ldr r0, [sp]
	str r2, [r0, #0x204]
	ldr r0, [sp]
	str r2, [r0, #0x1fc]
	ldr r0, [sp]
	ldr r0, [r0, #0x1f8]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x1f8]
	ldr r0, [sp]
	str r1, [r0, #0x1f8]
	ldr r0, [sp]
	str r1, [r0, #0x20c]
	ldr r0, [sp]
	ldr r0, [r0, #0x208]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x208]
	ldr r0, [sp]
	str r1, [r0, #0x208]
	ldr r0, [sp]
	str r1, [r0, #0x218]
	ldr r0, [sp]
	str r1, [r0, #0x21c]
	ldr r0, [sp]
	str r1, [r0, #0x214]
	ldr r0, [sp]
	ldr r0, [r0, #0x210]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x210]
	ldr r0, [sp]
	str r1, [r0, #0x210]
	ldr r0, [sp]
	str r1, [r0, #0x5e8]
	ldr r0, [sp]
	str r1, [r0, #0x5ec]
	ldr r0, [sp]
	str r1, [r0, #0x5e4]
	ldr r0, [sp]
	ldr r0, [r0, #0x5e0]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x5e0]
	ldr r0, [sp]
	str r1, [r0, #0x5e0]
	ldr r0, [sp]
	str r1, [r0, #0x5f8]
	ldr r0, [sp]
	str r1, [r0, #0x5fc]
	ldr r0, [sp]
	str r1, [r0, #0x5f4]
	ldr r0, [sp]
	ldr r0, [r0, #0x5f0]
	bl gsifree
	ldr r0, [sp]
	mov r2, #0
	str r2, [r0, #0x5f0]
	ldr r1, [sp]
	mov r0, r4
	str r2, [r1, #0x5f0]
	bl GpiStatusInfoKeysDestroy
	add r0, sp, #0
	bl GpiStatusInfoKeysInit
	movs r5, r0
	beq _022FFF7C
	add r0, sp, #0
	bl GpiDestroy
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
_022FFF7C:
	ldr r0, [sp]
	mov r1, #2
	str r1, [r0, #0x234]
	ldr r0, [sp]
	ldr r1, [r0, #0x5c4]
	cmp r1, #0
	beq _022FFFB0
_022FFF98:
	mov r0, r4
	bl GpiRemoveOperation
	ldr r0, [sp]
	ldr r1, [r0, #0x5c4]
	cmp r1, #0
	bne _022FFF98
_022FFFB0:
	mov r2, #0
	str r2, [r0, #0x5c4]
	ldr r3, [sp]
	ldr r1, _02300028 ; =GpiResetProfile
	mov r0, r4
	str r2, [r3, #0x5d0]
	bl GpiProfileMap
	mov r0, #0
	ldr r1, [sp]
	sub r2, r0, #1
	str r0, [r1, #0x19c]
	ldr r1, [sp]
	str r0, [r1, #0x1a0]
	ldr r1, [sp]
	str r0, [r1, #0x198]
	ldr r1, [sp]
	str r0, [r1, #0x238]
	ldr r1, [sp]
	str r0, [r1, #0x5bc]
	ldr r1, [sp]
	str r0, [r1, #0x5d4]
	ldr r1, [sp]
	str r2, [r1, #0x23c]
	ldr r1, [sp]
	strb r0, [r1, #0x3b8]
	ldr r1, [sp]
	strb r0, [r1, #0x4b8]
	ldr r1, [sp]
	str r0, [r1, #0x630]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02300028: .word GpiResetProfile
	arm_func_end GpiReset

	arm_func_start GpiProcessConnectionManager
GpiProcessConnectionManager: ; 0x0230002C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	mov r1, #0
	mov r4, r0
	str r1, [sp, #8]
	ldr r8, [r4]
	bl current_time_gsi
	mov sb, r0
_0230004C:
	mov r0, r4
	add r1, r8, #0x210
	bl GpiAddLocalInfo
	ldr r0, [r8, #0x218]
	mov r1, #1
	cmp r0, #0
	strgt sb, [r8, #0x630]
	ldr r0, _02300384 ; =ov00_0231AD34
	str r1, [sp]
	str r0, [sp, #4]
	ldr r1, [r8, #0x1f0]
	add r3, sp, #8
	mov r0, r4
	add r2, r8, #0x210
	bl GpiSendFromBuffer
	cmp r0, #0
	addne sp, sp, #0x14
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r1, sp, #8
	ldr r0, _02300384 ; =ov00_0231AD34
	str r1, [sp]
	str r0, [sp, #4]
	ldr r1, [r8, #0x1f0]
	add r3, sp, #0xc
	mov r0, r4
	add r2, r8, #0x1f8
	bl GpiRecvToBuffer
	cmp r0, #0
	beq _023000F8
	cmp r0, #3
	addne sp, sp, #0x14
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, _02300388 ; =ov00_0231AD38
	mov r0, r4
	mov r1, #5
	bl GpiSetError
	mov r0, r4
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023000F8:
	ldr r0, [r8, #0x1f8]
	ldr r1, _0230038C ; =ov00_0231AD64
	bl strstr
	movs sl, r0
	beq ov00_023002F0
	ldr fp, _02300390 ; =ov00_0231AD7C
	ldr r5, _02300394 ; =ov00_0231AD94
	mov r6, #0x800
	mov r7, #0
_0230011C:
	str sb, [r8, #0x630]
	strb r7, [sl]
	ldr r0, [r8, #0x1f8]
	sub r1, sl, r0
	str r1, [sp, #0xc]
	ldr r0, [r8, #0x20c]
	cmp r1, r0
	ble _02300180
	ldr r0, [r8, #0x20c]
	cmp r1, #0x800
	movlt r1, r6
	add r0, r0, r1
	str r0, [r8, #0x20c]
	add r1, r0, #1
	ldr r0, [r8, #0x208]
	bl gsirealloc
	cmp r0, #0
	bne _0230017C
	ldr r1, _02300398 ; =ov00_0231AD6C
	mov r0, r4
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230017C:
	str r0, [r8, #0x208]
_02300180:
	ldr r2, [sp, #0xc]
	ldr r0, [r8, #0x208]
	ldr r1, [r8, #0x1f8]
	add r2, r2, #1
	bl memcpy
	ldr r0, [r8, #0x1f8]
	add r1, sl, #7
	ldr r2, [r8, #0x200]
	sub r0, r1, r0
	sub r0, r2, r0
	str r0, [r8, #0x200]
	add r2, r0, #1
	ldr r0, [r8, #0x1f8]
	bl memmove
	ldr sl, [r8, #0x208]
	mov r1, fp
	mov r0, sl
	bl strstr
	cmp r0, #0
	beq _02300210
	add r0, r0, #4
	bl atoi
	mov r2, r0
	mov r0, r4
	add r1, sp, #0x10
	bl GpiFindOperationByID
	cmp r0, #0
	beq _023002DC
	mov r0, r4
	ldr r1, [sp, #0x10]
	ldr r2, [r8, #0x208]
	bl GpiProcessOperation
	cmp r0, #0
	beq _023002DC
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300210:
	mov r1, sl
	mov r0, r4
	mov r2, #1
	bl GpiCheckForError
	cmp r0, #0
	addne sp, sp, #0x14
	movne r0, #4
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr sl, [r8, #0x208]
	ldr r1, _0230039C ; =ov00_0231AD84
	mov r0, sl
	mov r2, #4
	bl strncmp
	cmp r0, #0
	bne _02300268
	mov r1, sl
	mov r0, r4
	bl GpiProcessRecvBuddyMessage
	cmp r0, #0
	beq _023002DC
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300268:
	ldr r1, _023003A0 ; =ov00_0231AD8C
	mov r0, sl
	mov r2, #4
	bl strncmp
	cmp r0, #0
	beq _023002DC
	mov r0, sl
	mov r1, r5
	mov r2, #4
	bl strncmp
	cmp r0, #0
	mov r0, sl
	bne _023002B0
	mov r1, r5
	add r2, r8, #0x610
	mov r3, #0x19
	bl GpiValueForKey
	b _023002DC
_023002B0:
	ldr r1, _023003A4 ; =ov00_0231AD9C
	mov r2, #5
	bl strncmp
	cmp r0, #0
	bne _023002DC
	mov r1, sl
	mov r0, r4
	bl GpiProcessRecvBuddyStatusInfo
	cmp r0, #0
	addne sp, sp, #0x14
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023002DC:
	ldr r0, [r8, #0x1f8]
	ldr r1, _0230038C ; =ov00_0231AD64
	bl strstr
	movs sl, r0
	bne _0230011C
	arm_func_end GpiProcessConnectionManager

	arm_func_start ov00_023002F0
ov00_023002F0: ; 023002F0
	ldr r0, [sp, #8]
	cmp r0, #0
	ldrne r0, [r8, #0x1f4]
	cmpne r0, #5
	beq _02300330
	ldr r2, _023003A8 ; =ov00_0231ADA4
	mov r0, r4
	mov r1, #7
	bl GpiSetError
	mov r0, r4
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300330:
	mov r0, r4
	bl GpiOperationsAreBlocking
	movs r5, r0
	beq _02300348
	mov r0, #0xa
	bl msleep
_02300348:
	cmp r5, #0
	bne _0230004C
	ldr r1, [r8, #0x630]
	ldr r0, _023003AC ; =0x0001D4C0
	sub r1, sb, r1
	cmp r1, r0
	bls _02300378
	ldr r2, _023003B0 ; =ov00_0231ADCC
	mov r0, r4
	add r1, r8, #0x210
	bl gpiAppendStringToBuffer
	str sb, [r8, #0x630]
_02300378:
	mov r0, #0
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02300384: .word ov00_0231AD34
_02300388: .word ov00_0231AD38
_0230038C: .word ov00_0231AD64
_02300390: .word ov00_0231AD7C
_02300394: .word ov00_0231AD94
_02300398: .word ov00_0231AD6C
_0230039C: .word ov00_0231AD84
_023003A0: .word ov00_0231AD8C
_023003A4: .word ov00_0231AD9C
_023003A8: .word ov00_0231ADA4
_023003AC: .word 0x0001D4C0
_023003B0: .word ov00_0231ADCC
	arm_func_end ov00_023002F0

	arm_func_start GpiProcess
GpiProcess: ; 0x023003B4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	ldr r6, [sl]
	mov sb, r1
	ldr r0, [r6, #0x1f4]
	mov r7, #0
	cmp r0, #1
	bne _0230044C
	mov r4, r7
	mov r5, #1
	mov fp, #0xa
_023003E0:
	mov r0, sl
	bl GpiCheckConnect
	movs r7, r0
	bne _02300408
	cmp sb, #0
	beq _02300408
	ldr r0, [r6, #0x1f4]
	cmp r0, #1
	moveq r8, r5
	beq _0230040C
_02300408:
	mov r8, r4
_0230040C:
	cmp r8, #0
	beq _0230041C
	mov r0, fp
	bl msleep
_0230041C:
	cmp r8, #0
	bne _023003E0
	cmp r7, #0
	beq _0230044C
	add r1, sp, #0
	mov r0, sl
	mov r2, #1
	bl GpiFindOperationByID
	cmp r0, #0
	ldrne r0, [sp]
	movne r1, #4
	strne r1, [r0, #0x1c]
_0230044C:
	ldr r0, [r6, #0x1f4]
	cmp r0, #3
	cmpne r0, #2
	cmpne r0, #5
	bne _02300488
	cmp r7, #0
	bne _02300474
	mov r0, sl
	bl GpiProcessConnectionManager
	mov r7, r0
_02300474:
	cmp r7, #0
	bne _02300488
	mov r0, sl
	bl GpiProcessPeers
	mov r7, r0
_02300488:
	cmp r7, #0
	bne _0230049C
	mov r0, sl
	bl GpiProcessSearches
	mov r7, r0
_0230049C:
	ldr r1, [r6, #0x5c4]
	str r1, [sp]
	cmp r1, #0
	beq _023004E8
_023004AC:
	ldr r0, [r1, #0x1c]
	cmp r0, #0
	ldreq r0, [r1, #0x20]
	streq r0, [sp]
	beq _023004DC
	mov r0, sl
	bl GpiFailedOpCallback
	ldr r1, [sp]
	mov r0, sl
	ldr r2, [r1, #0x20]
	str r2, [sp]
	bl GpiRemoveOperation
_023004DC:
	ldr r1, [sp]
	cmp r1, #0
	bne _023004AC
_023004E8:
	mov r0, sl
	mov r1, sb
	bl GpiProcessCallbacks
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r6, #0x5bc]
	cmp r0, #0
	beq _0230051C
	mov r0, sl
	mov r1, #0
	bl GpiDisconnect
	mov r0, sl
	bl GpiReset
_0230051C:
	mov r0, r7
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GpiProcess

	arm_func_start GpiSendAuthBuddyRequest
GpiSendAuthBuddyRequest: ; 0x02300524
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r4, [r6]
	ldr r2, _023005B8 ; =ov00_0231ADD8
	mov r5, r1
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _023005BC ; =ov00_0231ADE4
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _023005C0 ; =ov00_0231ADF0
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, [r5]
	bl gpiAppendIntToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _023005C4 ; =ov00_0231AE00
	bl gpiAppendStringToBuffer
	ldr r2, [r5, #0x14]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _023005C8 ; =ov00_0231AE08
	bl gpiAppendStringToBuffer
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_023005B8: .word ov00_0231ADD8
_023005BC: .word ov00_0231ADE4
_023005C0: .word ov00_0231ADF0
_023005C4: .word ov00_0231AE00
_023005C8: .word ov00_0231AE08
	arm_func_end GpiSendAuthBuddyRequest

	arm_func_start GpiProcessRecvBuddyMessage
GpiProcessRecvBuddyMessage: ; 0x023005CC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x150
	sub sp, sp, #0x1000
	mov r7, r1
	mov r6, r0
	ldr r1, _023011B8 ; =ov00_0231AE10
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	ldr r4, [r6]
	bl GpiValueForKey
	cmp r0, #0
	bne _02300630
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300630:
	add r0, sp, #0x150
	bl atoi
	mov r8, r0
	ldr r1, _023011C0 ; =ov00_0231AE48
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	bl GpiValueForKey
	cmp r0, #0
	bne _02300688
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300688:
	add r0, sp, #0x150
	bl atoi
	mov sb, r0
	ldr r1, _023011C4 ; =ov00_0231AE4C
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	bl GpiValueForKey
	cmp r0, #0
	beq _023006BC
	add r0, sp, #0x150
	bl atoi
	b _023006C4
_023006BC:
	mov r0, #0
	bl time_gsi
_023006C4:
	mov r5, r0
	cmp r8, #0x64
	bgt _023006FC
	bge _02300BFC
	cmp r8, #6
	addls pc, pc, r8, lsl #2
	b _023011A8
_023006E0: ; jump table
	b _023011A8 ; case 0
	b _02300718 ; case 1
	b _02300938 ; case 2
	b _023011A8 ; case 3
	b _02300AFC ; case 4
	b _02300828 ; case 5
	b _02300B7C ; case 6
_023006FC:
	cmp r8, #0x65
	bgt _0230070C
	beq _02300FAC
	b _023011A8
_0230070C:
	cmp r8, #0x66
	beq _0230113C
	b _023011A8
_02300718:
	ldr r1, [r4, #0x1c0]
	ldr r0, [r4, #0x1c4]
	str r1, [sp, #0x38]
	str r0, [sp, #0x3c]
	cmp r1, #0
	beq _023011A8
	mov r0, #0xc
	bl gsimalloc
	movs r4, r0
	bne _0230075C
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230075C:
	ldr r1, _023011CC ; =ov00_0231AE64
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	bl GpiValueForKey
	cmp r0, #0
	bne _023007A8
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023007A8:
	add r0, sp, #0x150
	bl strlen
	add r0, r0, #1
	bl gsimalloc
	str r0, [r4, #8]
	cmp r0, #0
	bne _023007E0
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023007E0:
	add r1, sp, #0x150
	bl strcpy
	str sb, [r4]
	str r5, [r4, #4]
	mov r2, #0
	str r2, [sp]
	mov r2, #2
	add r1, sp, #0x38
	str r2, [sp, #4]
	mov r0, r6
	mov r3, r4
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _023011A8
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300828:
	ldr r1, [r4, #0x1c8]
	ldr r0, [r4, #0x1cc]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	cmp r1, #0
	beq _023011A8
	mov r0, #0xc
	bl gsimalloc
	movs r4, r0
	bne _0230086C
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230086C:
	ldr r1, _023011CC ; =ov00_0231AE64
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	bl GpiValueForKey
	cmp r0, #0
	bne _023008B8
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023008B8:
	add r0, sp, #0x150
	bl strlen
	add r0, r0, #1
	bl gsimalloc
	str r0, [r4, #8]
	cmp r0, #0
	bne _023008F0
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023008F0:
	add r1, sp, #0x150
	bl strcpy
	str sb, [r4]
	str r5, [r4, #4]
	mov r2, #0
	str r2, [sp]
	mov r2, #0xb
	add r1, sp, #8
	str r2, [sp, #4]
	mov r0, r6
	mov r3, r4
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _023011A8
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300938:
	mov r0, r6
	mov r1, sb
	bl GpiProfileListAdd
	movs r8, r0
	bne _02300968
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300968:
	ldr r1, _023011CC ; =ov00_0231AE64
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	bl GpiValueForKey
	cmp r0, #0
	bne _023009B4
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023009B4:
	ldr r1, _023011D0 ; =ov00_0231AE6C
	add r0, sp, #0x150
	bl strstr
	movs r7, r0
	bne _023009F8
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023009F8:
	mov r1, #0
	add r0, r7, #8
	strb r1, [r7]
	bl strlen
	cmp r0, #0x20
	beq _02300A40
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300A40:
	ldr r0, [r8, #0x14]
	bl gsifree
	mov r0, #0
	str r0, [r8, #0x14]
	add r0, r7, #8
	bl goastrdup
	str r0, [r8, #0x14]
	ldr r0, [r8, #0x18]
	add r0, r0, #1
	str r0, [r8, #0x18]
	ldr r1, [r4, #0x1b0]
	ldr r0, [r4, #0x1b4]
	str r1, [sp, #0x10]
	str r0, [sp, #0x14]
	cmp r1, #0
	beq _023011A8
	ldr r0, _023011D4 ; =0x0000040C
	bl gsimalloc
	movs r4, r0
	bne _02300AAC
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300AAC:
	ldr r2, _023011D8 ; =0x00000401
	add r1, sp, #0x150
	add r0, r4, #8
	bl strzcpy_gsi
	str sb, [r4]
	str r5, [r4, #4]
	mov r2, #0
	str r2, [sp]
	mov r2, #6
	add r1, sp, #0x10
	str r2, [sp, #4]
	mov r0, r6
	mov r3, r4
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _023011A8
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300AFC:
	ldr r1, [r4, #0x1e0]
	ldr r0, [r4, #0x1e4]
	str r1, [sp, #0x18]
	str r0, [sp, #0x1c]
	cmp r1, #0
	beq _023011A8
	mov r0, #8
	bl gsimalloc
	movs r3, r0
	bne _02300B40
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300B40:
	str sb, [r3]
	str r5, [r3, #4]
	mov r2, #0
	str r2, [sp]
	mov r2, #0xa
	add r1, sp, #0x18
	str r2, [sp, #4]
	mov r0, r6
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _023011A8
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300B7C:
	ldr r1, [r4, #0x1e8]
	ldr r0, [r4, #0x1ec]
	str r1, [sp, #0x20]
	str r0, [sp, #0x24]
	cmp r1, #0
	beq _023011A8
	mov r0, #8
	bl gsimalloc
	movs r3, r0
	bne _02300BC0
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300BC0:
	str sb, [r3]
	str r5, [r3, #4]
	mov r2, #0
	str r2, [sp]
	mov r2, #0xc
	add r1, sp, #0x20
	str r2, [sp, #4]
	mov r0, r6
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _023011A8
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300BFC:
	mov r0, r6
	mov r1, sb
	bl GpiProfileListAdd
	movs r8, r0
	bne _02300C2C
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300C2C:
	ldr r0, [r8, #8]
	cmp r0, #0
	bne _02300CCC
	mov r0, #0x1c
	bl gsimalloc
	str r0, [r8, #8]
	cmp r0, #0
	bne _02300C68
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300C68:
	mov r2, #7
	mov r1, #0
_02300C70:
	strb r1, [r0]
	strb r1, [r0, #1]
	strb r1, [r0, #2]
	strb r1, [r0, #3]
	add r0, r0, #4
	subs r2, r2, #1
	bne _02300C70
	ldr r0, [r8, #0xc]
	cmp r0, #0
	beq _02300CB8
	ldr r1, [r0]
	ldr r0, [r8, #8]
	str r1, [r0]
	ldr r0, [r8, #0xc]
	bl GpiRemoveBuddyStatusInfo
	mov r0, #0
	str r0, [r8, #0xc]
	b _02300CCC
_02300CB8:
	ldr r1, [r4, #0x5d0]
	add r0, r1, #1
	str r0, [r4, #0x5d0]
	ldr r0, [r8, #8]
	str r1, [r0]
_02300CCC:
	ldr r1, _023011CC ; =ov00_0231AE64
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	ldr sl, [r8, #8]
	bl GpiValueForKey
	cmp r0, #0
	bne _02300D1C
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300D1C:
	ldr r1, _023011DC ; =ov00_0231AE78
	add r0, sp, #0x150
	add r2, sp, #0x40
	mov r3, #0x10
	bl GpiValueForKey
	cmp r0, #0
	bne _02300D68
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300D68:
	add r0, sp, #0x40
	bl atoi
	str r0, [sl, #4]
	ldr r0, [sl, #8]
	bl gsifree
	mov r0, #0
	str r0, [sl, #8]
	ldr r1, _023011E0 ; =ov00_0231AE7C
	add r0, sp, #0x150
	add r2, sp, #0x50
	mov r3, #0x100
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streqb r0, [sp, #0x50]
	add r0, sp, #0x50
	bl goastrdup
	str r0, [sl, #8]
	cmp r0, #0
	bne _02300DD4
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300DD4:
	ldr r0, [sl, #0xc]
	bl gsifree
	mov r7, #0
	ldr r1, _023011E4 ; =ov00_0231AE84
	add r0, sp, #0x150
	add r2, sp, #0x50
	mov r3, #0x100
	str r7, [sl, #0xc]
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, r7
	streqb r0, [sp, #0x50]
	add r0, sp, #0x50
	bl goastrdup
	str r0, [sl, #0xc]
	cmp r0, #0
	bne _02300E34
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300E34:
	ldr r1, _023011E8 ; =ov00_0231AE8C
	add r0, sp, #0x150
	add r2, sp, #0x40
	mov r3, #0x10
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	beq _02300EAC
	add r0, sp, #0x40
	bl atoi
	mov r8, r0
	add r0, sp, #0x40
	bl atoi
	mov fp, r0
	add r0, sp, #0x40
	bl atoi
	mov r7, r0
	add r0, sp, #0x40
	bl atoi
	mov r1, r7, lsr #0x18
	mov r0, r0, lsr #8
	mov r2, fp, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	mov r3, r8, lsl #0x18
	orr r0, r1, r0
	and r2, r2, #0xff0000
	and r1, r3, #0xff000000
	orr r0, r2, r0
	orr r0, r1, r0
_02300EAC:
	ldr r1, _023011EC ; =ov00_0231AE94
	str r0, [sl, #0x10]
	add r0, sp, #0x150
	add r2, sp, #0x40
	mov r3, #0x10
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	beq _02300EF4
	add r0, sp, #0x40
	bl atoi
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
_02300EF4:
	ldr r1, _023011F0 ; =ov00_0231AE98
	strh r0, [sl, #0x14]
	add r0, sp, #0x150
	add r2, sp, #0x40
	mov r3, #0x10
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	beq _02300F20
	add r0, sp, #0x40
	bl atoi
_02300F20:
	str r0, [sl, #0x18]
	ldr r1, [r4, #0x1b8]
	ldr r0, [r4, #0x1bc]
	str r1, [sp, #0x28]
	str r0, [sp, #0x2c]
	cmp r1, #0
	beq _023011A8
	mov r0, #0xc
	bl gsimalloc
	movs r3, r0
	bne _02300F68
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300F68:
	str sb, [r3]
	ldr r0, [sl]
	mov r2, #0
	str r0, [r3, #8]
	str r5, [r3, #4]
	str r2, [sp]
	mov r2, #5
	add r1, sp, #0x28
	str r2, [sp, #4]
	mov r0, r6
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _023011A8
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300FAC:
	ldr r1, _023011CC ; =ov00_0231AE64
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	bl GpiValueForKey
	cmp r0, #0
	bne _02300FF8
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300FF8:
	ldr r1, _023011EC ; =ov00_0231AE94
	add r0, sp, #0x150
	bl strstr
	cmp r0, #0
	bne _0230103C
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230103C:
	ldrsb r1, [r0, #3]
	cmp r1, #0
	bne _02301078
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301078:
	add r0, r0, #3
	bl atoi
	mov r5, r0
	ldr r1, _023011F4 ; =ov00_0231AEA0
	add r0, sp, #0x150
	bl strstr
	movs r1, r0
	moveq r0, #0
	streqb r0, [sp, #0x50]
	beq _023010B0
	add r0, sp, #0x50
	add r1, r1, #3
	mov r2, #0x100
	bl strzcpy_gsi
_023010B0:
	ldr r1, [r4, #0x1d0]
	ldr r0, [r4, #0x1d4]
	str r1, [sp, #0x30]
	str r0, [sp, #0x34]
	cmp r1, #0
	beq _023011A8
	mov r0, #0x108
	bl gsimalloc
	movs r4, r0
	bne _023010F4
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023010F4:
	str sb, [r4]
	add r1, sp, #0x50
	add r0, r4, #8
	str r5, [r4, #4]
	bl strcpy
	mov r2, #0
	str r2, [sp]
	add r1, sp, #0x30
	str r2, [sp, #4]
	mov r0, r6
	mov r3, r4
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _023011A8
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230113C:
	ldr r1, _023011CC ; =ov00_0231AE64
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	bl GpiValueForKey
	cmp r0, #0
	bne _02301188
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301188:
	mov r4, #0
	str r4, [sp]
	ldr r3, _023011F8 ; =ov00_0231AEA4
	mov r0, r6
	mov r1, sb
	mov r2, #0x67
	str r4, [sp, #4]
	bl GpiSendBuddyMessage
_023011A8:
	mov r0, #0
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_023011B8: .word ov00_0231AE10
_023011BC: .word ov00_0231AE18
_023011C0: .word ov00_0231AE48
_023011C4: .word ov00_0231AE4C
_023011C8: .word ov00_0231AE54
_023011CC: .word ov00_0231AE64
_023011D0: .word ov00_0231AE6C
_023011D4: .word 0x0000040C
_023011D8: .word 0x00000401
_023011DC: .word ov00_0231AE78
_023011E0: .word ov00_0231AE7C
_023011E4: .word ov00_0231AE84
_023011E8: .word ov00_0231AE8C
_023011EC: .word ov00_0231AE94
_023011F0: .word ov00_0231AE98
_023011F4: .word ov00_0231AEA0
_023011F8: .word ov00_0231AEA4
	arm_func_end GpiProcessRecvBuddyMessage

	arm_func_start GpiProcessRecvBuddyStatusInfo
GpiProcessRecvBuddyStatusInfo: ; 0x023011FC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	sub sp, sp, #0x400
	mov r7, r0
	mov r0, #0
	mov r6, r1
	ldr r4, [r7]
	bl time_gsi
	mov fp, r0
	ldr r1, _02301A08 ; =ov00_0231AEA8
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl GpiValueForKey
	cmp r0, #0
	bne _0230126C
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230126C:
	add r0, sp, #0x14
	bl atoi
	str r0, [sp, #8]
	ldr r1, [sp, #8]
	mov r0, r7
	bl GpiProfileListAdd
	movs r8, r0
	bne _023012A8
	ldr r1, _02301A10 ; =ov00_0231AE54
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023012A8:
	ldr r5, [r8, #0xc]
	cmp r5, #0
	bne _02301374
	mov r0, #0x3c
	bl gsimalloc
	str r0, [r8, #0xc]
	cmp r0, #0
	bne _023012E4
	ldr r1, _02301A10 ; =ov00_0231AE54
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023012E4:
	mov r1, #0
	mov r2, #0x3c
	bl memset
	ldr r0, [r8, #8]
	cmp r0, #0
	beq _0230131C
	ldr r1, [r0]
	ldr r0, [r8, #0xc]
	str r1, [r0]
	ldr r0, [r8, #8]
	bl GpiRemoveBuddyStatus
	mov r0, #0
	str r0, [r8, #8]
	b _02301330
_0230131C:
	ldr r1, [r4, #0x5d0]
	add r0, r1, #1
	str r0, [r4, #0x5d0]
	ldr r0, [r8, #0xc]
	str r1, [r0]
_02301330:
	ldr r2, _02301A14 ; =GpiStatusInfoKeyFree
	mov r0, #8
	mov r1, #1
	bl ArrayNew_Gsi
	ldr r1, [r8, #0xc]
	str r0, [r1, #0x38]
	ldr r5, [r8, #0xc]
	ldr r0, [r5, #0x38]
	cmp r0, #0
	bne _02301374
	ldr r1, _02301A10 ; =ov00_0231AE54
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301374:
	ldr r1, _02301A18 ; =ov00_0231AEB4
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl GpiValueForKey
	cmp r0, #0
	bne _023013C0
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023013C0:
	add r0, sp, #0x14
	bl atoi
	str r0, [r5, #4]
	ldr r1, _02301A1C ; =ov00_0231AEBC
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl GpiValueForKey
	cmp r0, #0
	bne _02301418
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301418:
	add r0, sp, #0x14
	bl atoi
	mov sl, r0
	add r0, sp, #0x14
	bl atoi
	mov sb, r0
	add r0, sp, #0x14
	bl atoi
	mov r8, r0
	add r0, sp, #0x14
	bl atoi
	mov r1, sl, lsl #0x18
	mov r3, r8, lsr #0x18
	mov r0, r0, lsr #8
	and r2, r1, #0xff000000
	mov r1, sb, lsl #8
	and r3, r3, #0xff
	and r0, r0, #0xff00
	orr r0, r3, r0
	and r1, r1, #0xff0000
	orr r0, r1, r0
	orr r0, r2, r0
	str r0, [r5, #0x1c]
	ldr r1, _02301A20 ; =ov00_0231AEC4
	mov r0, r6
	add r2, sp, #0x14
	mov r3, #0x400
	bl GpiValueForKey
	cmp r0, #0
	bne _023014C0
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023014C0:
	add r0, sp, #0x14
	bl atoi
	strh r0, [r5, #0x20]
	ldr r1, _02301A24 ; =ov00_0231AECC
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl GpiValueForKey
	cmp r0, #0
	bne _02301518
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301518:
	add r0, sp, #0x14
	bl atoi
	mov sl, r0
	add r0, sp, #0x14
	bl atoi
	mov sb, r0
	add r0, sp, #0x14
	bl atoi
	mov r8, r0
	add r0, sp, #0x14
	bl atoi
	mov r1, sl, lsl #0x18
	mov r3, r8, lsr #0x18
	mov r0, r0, lsr #8
	and r2, r1, #0xff000000
	mov r1, sb, lsl #8
	and r3, r3, #0xff
	and r0, r0, #0xff00
	orr r0, r3, r0
	and r1, r1, #0xff0000
	orr r0, r1, r0
	orr r0, r2, r0
	str r0, [r5, #0x24]
	ldr r1, _02301A28 ; =ov00_0231AED8
	mov r0, r6
	add r2, sp, #0x14
	mov r3, #0x400
	bl GpiValueForKey
	cmp r0, #0
	bne _023015C0
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023015C0:
	add r0, sp, #0x14
	bl atoi
	mov sl, r0
	add r0, sp, #0x14
	bl atoi
	mov sb, r0
	add r0, sp, #0x14
	bl atoi
	mov r8, r0
	add r0, sp, #0x14
	bl atoi
	mov r1, sl, lsl #0x18
	mov r3, r8, lsr #0x18
	mov r0, r0, lsr #8
	and r2, r1, #0xff000000
	mov r1, sb, lsl #8
	and r3, r3, #0xff
	and r0, r0, #0xff00
	orr r0, r3, r0
	and r1, r1, #0xff0000
	orr r0, r1, r0
	orr r0, r2, r0
	str r0, [r5, #0x28]
	ldr r1, _02301A2C ; =ov00_0231AEE4
	mov r0, r6
	add r2, sp, #0x14
	mov r3, #0x400
	bl GpiValueForKey
	cmp r0, #0
	bne _02301668
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301668:
	add r0, sp, #0x14
	bl atoi
	strh r0, [r5, #0x2c]
	ldr r1, _02301A30 ; =ov00_0231AEEC
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl GpiValueForKey
	cmp r0, #0
	bne _023016C0
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023016C0:
	add r0, sp, #0x14
	bl atoi
	strh r0, [r5, #0x2e]
	ldr r1, _02301A34 ; =ov00_0231AEF4
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl GpiValueForKey
	cmp r0, #0
	bne _02301718
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301718:
	add r0, sp, #0x14
	bl atoi
	str r0, [r5, #0x18]
	ldr r0, [r5, #8]
	bl gsifree
	mov r0, #0
	str r0, [r5, #8]
	ldr r1, _02301A38 ; =ov00_0231AF00
	mov r0, r6
	add r2, sp, #0x14
	mov r3, #0x400
	bl GpiValueForKey
	cmp r0, #0
	bne _02301780
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301780:
	add r0, sp, #0x14
	bl goastrdup
	str r0, [r5, #8]
	ldr r0, [r5, #0xc]
	bl gsifree
	mov r0, #0
	str r0, [r5, #0xc]
	ldr r1, _02301A3C ; =ov00_0231AF0C
	mov r0, r6
	add r2, sp, #0x14
	mov r3, #0x400
	bl GpiValueForKey
	cmp r0, #0
	bne _023017E8
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023017E8:
	add r0, sp, #0x14
	bl goastrdup
	str r0, [r5, #0xc]
	ldr r0, [r5, #0x10]
	bl gsifree
	mov r0, #0
	str r0, [r5, #0x10]
	ldr r1, _02301A40 ; =ov00_0231AF18
	mov r0, r6
	add r2, sp, #0x14
	mov r3, #0x400
	bl GpiValueForKey
	cmp r0, #0
	bne _02301850
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301850:
	add r0, sp, #0x14
	bl goastrdup
	str r0, [r5, #0x10]
	ldr r0, [r5, #0x14]
	bl gsifree
	mov r0, #0
	str r0, [r5, #0x14]
	ldr r1, _02301A44 ; =ov00_0231AF24
	mov r0, r6
	add r2, sp, #0x14
	mov r3, #0x400
	bl GpiValueForKey
	cmp r0, #0
	bne _023018B8
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023018B8:
	add r0, sp, #0x14
	bl goastrdup
	str r0, [r5, #0x14]
	ldr r1, _02301A48 ; =ov00_0231AF30
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl GpiValueForKey
	cmp r0, #0
	bne _02301910
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301910:
	add r0, sp, #0x14
	bl atoi
	str r0, [r5, #0x34]
	ldr r1, _02301A4C ; =ov00_0231AF3C
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl GpiValueForKey
	cmp r0, #0
	bne _02301968
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301968:
	add r0, sp, #0x14
	bl atoi
	str r0, [r5, #0x30]
	ldr r1, [r4, #0x1b8]
	ldr r0, [r4, #0x1bc]
	str r1, [sp, #0xc]
	str r0, [sp, #0x10]
	cmp r1, #0
	beq _023019F8
	mov r0, #0xc
	bl gsimalloc
	movs r3, r0
	bne _023019B8
	ldr r1, _02301A10 ; =ov00_0231AE54
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023019B8:
	str fp, [r3, #4]
	ldr r0, [r5]
	mov r2, #0
	str r0, [r3, #8]
	ldr r0, [sp, #8]
	add r1, sp, #0xc
	str r0, [r3]
	str r2, [sp]
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x14
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023019F8:
	mov r0, #0
	add sp, sp, #0x14
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02301A08: .word ov00_0231AEA8
_02301A0C: .word ov00_0231AE18
_02301A10: .word ov00_0231AE54
_02301A14: .word GpiStatusInfoKeyFree
_02301A18: .word ov00_0231AEB4
_02301A1C: .word ov00_0231AEBC
_02301A20: .word ov00_0231AEC4
_02301A24: .word ov00_0231AECC
_02301A28: .word ov00_0231AED8
_02301A2C: .word ov00_0231AEE4
_02301A30: .word ov00_0231AEEC
_02301A34: .word ov00_0231AEF4
_02301A38: .word ov00_0231AF00
_02301A3C: .word ov00_0231AF0C
_02301A40: .word ov00_0231AF18
_02301A44: .word ov00_0231AF24
_02301A48: .word ov00_0231AF30
_02301A4C: .word ov00_0231AF3C
	arm_func_end GpiProcessRecvBuddyStatusInfo

	arm_func_start GpiSendServerBuddyMessage
GpiSendServerBuddyMessage: ; 0x02301A50
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0xdb0
	mov r7, r0
	mov r5, r2
	mov r6, r1
	ldr r2, _02301B14 ; =0x00000DAD
	add r0, sp, #0
	mov r1, r3
	ldr r4, [r7]
	bl strzcpy_gsi
	ldr r2, _02301B18 ; =ov00_0231AE10
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r7
	mov r2, r5
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02301B1C ; =ov00_0231ADE4
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02301B20 ; =ov00_0231AF4C
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r2, r6
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02301B24 ; =ov00_0231AE64
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r4, #0x210
	add r2, sp, #0
	bl gpiAppendStringToBuffer
	ldr r2, _02301B28 ; =ov00_0231AE08
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, #0
	add sp, sp, #0xdb0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02301B14: .word 0x00000DAD
_02301B18: .word ov00_0231AE10
_02301B1C: .word ov00_0231ADE4
_02301B20: .word ov00_0231AF4C
_02301B24: .word ov00_0231AE64
_02301B28: .word ov00_0231AE08
	arm_func_end GpiSendServerBuddyMessage

	arm_func_start GpiSendBuddyMessage
GpiSendBuddyMessage: ; 0x02301B2C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #4
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl GpiGetPeerByProfile
	movs r4, r0
	bne _02301C0C
	add r2, sp, #0
	mov r0, r8
	mov r1, r7
	bl GpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	ldrne r0, [r0, #0xc]
	cmpne r0, #0
	ldrneh r0, [r0, #0x20]
	cmpne r0, #0
	bne _02301BAC
	ldr r0, [sp, #0x20]
	cmp r0, #0xb00
	addeq sp, sp, #4
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov r0, r8
	mov r1, r7
	mov r2, r6
	mov r3, r5
	bl GpiSendServerBuddyMessage
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02301BAC:
	mov r0, r8
	mov r1, r7
	mov r2, #1
	bl GpiAddPeer
	movs r4, r0
	addeq sp, sp, #4
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r0, [sp]
	mov r1, r4
	ldr r0, [r0, #0x1c]
	cmp r0, #0
	mov r0, r8
	bne _02301BF8
	bl GpiPeerGetSig
	cmp r0, #0
	beq _02301C7C
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02301BF8:
	bl GpiPeerStartConnect
	cmp r0, #0
	beq _02301C7C
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02301C0C:
	ldr r0, [r4]
	cmp r0, #0x6a
	bne _02301C7C
	add r2, sp, #0
	mov r0, r8
	mov r1, r7
	bl GpiGetProfile
	cmp r0, #0
	beq _02301C7C
	ldr r0, [sp]
	ldr r1, [r0, #0xc]
	cmp r1, #0
	movne r0, #0
	strneh r0, [r1, #0x20]
	ldr r0, [sp, #0x20]
	cmp r0, #0xb00
	addeq sp, sp, #4
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	cmp r6, #0x64
	bge _02301C7C
	mov r0, r8
	mov r1, r7
	mov r2, r6
	mov r3, r5
	bl GpiSendServerBuddyMessage
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02301C7C:
	ldr r1, [sp, #0x24]
	cmp r1, #0
	beq _02301C90
	mov r0, r4
	bl GpiPeerAddOp
_02301C90:
	mov r0, r8
	mov r1, r4
	mov r2, r6
	mov r3, r5
	bl GpiPeerAddMessage
	cmp r0, #0
	moveq r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	arm_func_end GpiSendBuddyMessage

	arm_func_start GpiBuddyHandleKeyRequest
GpiBuddyHandleKeyRequest: ; 0x02301CB4
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0xc
	mov r4, r1
	add r1, sp, #8
	mov r5, r0
	bl GpiSaveKeysToBuffer
	cmp r0, #0
	addne sp, sp, #0xc
	ldmneia sp!, {r4, r5, pc}
	ldr r0, [sp, #8]
	mov r2, #0x69
	cmp r0, #0
	ldreq r0, _02301D4C ; =ov00_0231AF50
	streq r0, [sp, #8]
	mov r0, #0xb00
	str r0, [sp]
	mov r0, #0
	str r0, [sp, #4]
	ldr r1, [r4, #0x10]
	ldr r3, [sp, #8]
	mov r0, r5
	bl GpiSendBuddyMessage
	cmp r0, #0
	addne sp, sp, #0xc
	ldmneia sp!, {r4, r5, pc}
	ldr r4, [sp, #8]
	ldr r1, _02301D4C ; =ov00_0231AF50
	mov r0, r4
	bl strcmp
	cmp r0, #0
	beq _02301D40
	mov r0, r4
	bl gsifree
	mov r0, #0
	str r0, [sp, #8]
_02301D40:
	mov r0, #0
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_02301D4C: .word ov00_0231AF50
	arm_func_end GpiBuddyHandleKeyRequest

	arm_func_start GpiBuddyHandleKeyReply
GpiBuddyHandleKeyReply: ; 0x02301D50
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x3c
	sub sp, sp, #0x800
	str r1, [sp, #8]
	str r2, [sp, #0xc]
	ldr r1, [r1, #0x10]
	add r2, sp, #0x38
	mov sl, r0
	bl GpiGetProfile
	cmp r0, #0
	bne _02301D98
	ldr r1, _02302190 ; =ov00_0231AF54
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0x3c
	add sp, sp, #0x800
	mov r0, #2
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301D98:
	ldr r1, _02302194 ; =ov00_0231AF50
	ldr r0, [sp, #0xc]
	bl strcmp
	cmp r0, #0
	bne _02301E58
	ldr r0, [sp, #8]
	ldr r4, [r0, #0x44]
	cmp r4, #0
	beq _02301DD0
_02301DBC:
	ldr r0, [r4, #0x10]
	cmp r0, #0x68
	ldrne r4, [r4, #0xc]
	cmpne r4, #0
	bne _02301DBC
_02301DD0:
	cmp r4, #0
	addeq sp, sp, #0x3c
	addeq sp, sp, #0x800
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	cmp r0, #0x68
	bne _02302180
	ldr r0, [r4, #8]
	cmp r0, #0
	beq _02302180
	mov r0, #0x10
	bl gsimalloc
	ldmib r4, {r5, r6}
	mov r3, r0
	mov r2, #0
	str r2, [r3, #4]
	str r2, [r3, #0xc]
	ldr r0, [sp, #8]
	str r2, [r3, #8]
	ldr r0, [r0, #0x10]
	add r1, sp, #0x30
	str r0, [r3]
	str r2, [sp]
	mov r0, sl
	str r6, [sp, #0x30]
	str r5, [sp, #0x34]
	str r2, [sp, #4]
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	ldr r0, [sp, #8]
	mov r1, r4
	bl GpiPeerRemoveOp
	b _02302180
_02301E58:
	mov r5, #0
	add r4, sp, #0x400
	add r3, sp, #0x600
	ldr r1, [sp, #0xc]
	add r4, r4, #0x3c
	add r2, sp, #0x28
	add r3, r3, #0x3c
	mov r0, sl
	str r5, [sp, #0x2c]
	str r5, [sp, #0x28]
	str r5, [sp, #0x24]
	str r4, [sp]
	bl GpiReadKeyAndValue
	add r0, sp, #0x600
	ldr r1, _02302198 ; =ov00_0231AF68
	add r0, r0, #0x3c
	bl strcmp
	cmp r0, #0
	beq _02301ED4
	ldr r2, _0230219C ; =ov00_0231AF70
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, r5
	bl GpiCallErrorCallback
	add sp, sp, #0x3c
	add sp, sp, #0x800
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301ED4:
	mov r0, r4
	bl atoi
	movs r8, r0
	bne _02301F90
	ldr r0, [sp, #8]
	ldr r4, [r0, #0x44]
	cmp r4, #0
	beq _02301F08
_02301EF4:
	ldr r0, [r4, #0x10]
	cmp r0, #0x68
	ldrne r4, [r4, #0xc]
	cmpne r4, #0
	bne _02301EF4
_02301F08:
	cmp r4, #0
	addeq sp, sp, #0x3c
	addeq sp, sp, #0x800
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	cmp r0, #0x68
	bne _02302180
	ldr r0, [r4, #8]
	cmp r0, #0
	beq _02302180
	mov r0, #0x10
	bl gsimalloc
	ldmib r4, {r5, r6}
	mov r3, r0
	mov r2, #0
	str r2, [r3, #4]
	str r2, [r3, #0xc]
	ldr r0, [sp, #8]
	str r2, [r3, #8]
	ldr r0, [r0, #0x10]
	add r1, sp, #0x1c
	str r0, [r3]
	str r2, [sp]
	mov r0, sl
	str r6, [sp, #0x1c]
	str r5, [sp, #0x20]
	str r2, [sp, #4]
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	ldr r0, [sp, #8]
	mov r1, r4
	bl GpiPeerRemoveOp
	b _02302180
_02301F90:
	mov r4, r8, lsl #2
	mov r0, r4
	bl gsimalloc
	str r0, [sp, #0x10]
	mov r0, r4
	bl gsimalloc
	mov fp, r0
	cmp r8, #0
	mov sb, r5
	ble _023020D4
	add r7, sp, #0x400
	add r6, sp, #0x600
	add r5, sp, #0x23c
	add r4, sp, #0x3c
	add r7, r7, #0x3c
	add r6, r6, #0x3c
_02301FD0:
	ldr r1, [sp, #0xc]
	mov r0, sl
	add r2, sp, #0x28
	mov r3, r6
	str r7, [sp]
	bl GpiReadKeyAndValue
	mov r0, r6
	bl strlen
	mov r1, #2
	str r1, [sp]
	mov r2, r0
	mov r0, r6
	mov r1, r5
	add r3, sp, #0x2c
	bl B64Decode
	ldr r2, [sp, #0x2c]
	mov r1, #0
	mov r0, r7
	strb r1, [r5, r2]
	bl strlen
	mov r1, #2
	str r1, [sp]
	mov r2, r0
	mov r0, r7
	mov r1, r4
	add r3, sp, #0x2c
	bl B64Decode
	ldr r2, [sp, #0x2c]
	mov r1, #0
	mov r0, r5
	strb r1, [r4, r2]
	bl goastrdup
	ldr r1, [sp, #0x10]
	str r0, [r1, sb, lsl #2]
	mov r0, r4
	bl goastrdup
	str r0, [fp, sb, lsl #2]
	ldr r1, [sp, #0x38]
	mov r0, sl
	ldr r1, [r1, #0xc]
	mov r2, r5
	ldr r1, [r1, #0x38]
	add r3, sp, #0x24
	bl GpiStatusInfoCheckKey
	cmp r0, #0
	ldreq r0, [sp, #0x24]
	cmpeq r0, #0
	mov r0, sl
	bne _023020B0
	ldr r1, [sp, #0x38]
	mov r2, r5
	ldr r1, [r1, #0xc]
	mov r3, r4
	ldr r1, [r1, #0x38]
	bl GpiStatusInfoAddKey
	b _023020C8
_023020B0:
	ldr r1, [sp, #0x38]
	mov r2, r5
	ldr r1, [r1, #0xc]
	mov r3, r4
	ldr r1, [r1, #0x38]
	bl GpiStatusInfoSetKey
_023020C8:
	add sb, sb, #1
	cmp sb, r8
	blt _02301FD0
_023020D4:
	ldr r0, [sp, #8]
	ldr r4, [r0, #0x44]
	cmp r4, #0
	beq _023020F8
_023020E4:
	ldr r0, [r4, #0x10]
	cmp r0, #0x68
	ldrne r4, [r4, #0xc]
	cmpne r4, #0
	bne _023020E4
_023020F8:
	cmp r4, #0
	addeq sp, sp, #0x3c
	addeq sp, sp, #0x800
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	cmp r0, #0x68
	bne _02302180
	ldr r0, [r4, #8]
	cmp r0, #0
	beq _02302180
	mov r0, #0x10
	bl gsimalloc
	ldmib r4, {r5, r6}
	mov r3, r0
	ldr r0, [sp, #0x10]
	str r8, [r3, #0xc]
	stmib r3, {r0, fp}
	ldr r0, [sp, #8]
	mov r2, #0
	ldr r0, [r0, #0x10]
	add r1, sp, #0x14
	str r0, [r3]
	str r2, [sp]
	mov r2, #0xe
	mov r0, sl
	str r6, [sp, #0x14]
	str r5, [sp, #0x18]
	str r2, [sp, #4]
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	ldr r0, [sp, #8]
	mov r1, r4
	bl GpiPeerRemoveOp
_02302180:
	mov r0, #0
	add sp, sp, #0x3c
	add sp, sp, #0x800
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02302190: .word ov00_0231AF54
_02302194: .word ov00_0231AF50
_02302198: .word ov00_0231AF68
_0230219C: .word ov00_0231AF70
	arm_func_end GpiBuddyHandleKeyReply

	arm_func_start GpiAuthBuddyRequest
GpiAuthBuddyRequest: ; 0x023021A0
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	add r2, sp, #0
	ldr r5, [r4]
	bl GpiGetProfile
	cmp r0, #0
	bne _023021D0
	ldr r1, _02302268 ; =ov00_0231AF54
	mov r0, r4
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, r4, r5, pc}
_023021D0:
	ldr r1, [sp]
	ldr r0, [r1, #0x14]
	cmp r0, #0
	bne _023021F4
	ldr r1, _02302268 ; =ov00_0231AF54
	mov r0, r4
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, r4, r5, pc}
_023021F4:
	mov r0, r4
	bl GpiSendAuthBuddyRequest
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, [sp]
	ldr r0, [r1, #0x18]
	sub r0, r0, #1
	str r0, [r1, #0x18]
	ldr r0, [r5, #0x100]
	cmp r0, #0
	bne _02302260
	ldr r1, [sp]
	ldr r0, [r1, #0x18]
	cmp r0, #0
	bgt _02302260
	ldr r0, [r1, #0x14]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x14]
	ldr r0, [sp]
	bl GpiCanFreeProfile
	cmp r0, #0
	beq _02302260
	ldr r1, [sp]
	mov r0, r4
	bl GpiRemoveProfile
_02302260:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02302268: .word ov00_0231AF54
	arm_func_end GpiAuthBuddyRequest

	arm_func_start GpiFixBuddyIndices
GpiFixBuddyIndices: ; 0x0230226C
	ldr r3, [r1, #8]
	cmp r3, #0
	beq _0230228C
	ldr r0, [r3]
	cmp r0, r2
	subgt r0, r0, #1
	strgt r0, [r3]
	bgt _023022A8
_0230228C:
	ldr r1, [r1, #0xc]
	cmp r1, #0
	beq _023022A8
	ldr r0, [r1]
	cmp r0, r2
	subgt r0, r0, #1
	strgt r0, [r1]
_023022A8:
	mov r0, #1
	bx lr
	arm_func_end GpiFixBuddyIndices

	arm_func_start GpiDeleteBuddy
GpiDeleteBuddy: ; 0x023022B0
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r5, r2
	mov r6, r0
	add r2, sp, #0
	ldr r4, [r6]
	bl GpiGetProfile
	cmp r0, #0
	bne _023022EC
	ldr r1, _02302504 ; =ov00_0231AF54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #4
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, pc}
_023022EC:
	cmp r5, #1
	bne _02302358
	ldr r2, _02302508 ; =ov00_0231AF94
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _0230250C ; =ov00_0231ADE4
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02302510 ; =ov00_0231AFA0
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, [sp]
	ldr r2, [r2]
	bl gpiAppendIntToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02302514 ; =ov00_0231AE08
	bl gpiAppendStringToBuffer
_02302358:
	ldr r0, [sp]
	ldr r1, [r0, #8]
	cmp r1, #0
	beq _023023F4
	ldr r0, [r1, #8]
	ldr r5, [r1]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #8]
	str r1, [r0, #8]
	ldr r0, [sp]
	ldr r0, [r0, #8]
	ldr r0, [r0, #0xc]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #8]
	str r1, [r0, #0xc]
	ldr r0, [sp]
	ldr r0, [r0, #8]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #8]
	ldr r0, [sp]
	bl GpiCanFreeProfile
	cmp r0, #0
	beq _023023D8
	ldr r1, [sp]
	mov r0, r6
	bl GpiRemoveProfile
_023023D8:
	ldr r0, [r4, #0x5d0]
	ldr r1, _02302518 ; =GpiFixBuddyIndices
	sub r3, r0, #1
	mov r0, r6
	mov r2, r5
	str r3, [r4, #0x5d0]
	bl GpiProfileMap
_023023F4:
	ldr r0, [sp]
	ldr r1, [r0, #0xc]
	cmp r1, #0
	beq _023024F8
	ldr r0, [r1, #8]
	ldr r5, [r1]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #8]
	ldr r0, [sp]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0xc]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #0xc]
	ldr r0, [sp]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x10]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #0x10]
	ldr r0, [sp]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x14]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #0x14]
	ldr r0, [sp]
	ldr r0, [r0, #0xc]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r0, [sp]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x38]
	cmp r0, #0
	beq _023024C0
	bl ArrayFree_Gsi
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #0x38]
_023024C0:
	ldr r0, [sp]
	bl GpiCanFreeProfile
	cmp r0, #0
	beq _023024DC
	ldr r1, [sp]
	mov r0, r6
	bl GpiRemoveProfile
_023024DC:
	ldr r0, [r4, #0x5d0]
	ldr r1, _02302518 ; =GpiFixBuddyIndices
	sub r3, r0, #1
	mov r0, r6
	mov r2, r5
	str r3, [r4, #0x5d0]
	bl GpiProfileMap
_023024F8:
	mov r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_02302504: .word ov00_0231AF54
_02302508: .word ov00_0231AF94
_0230250C: .word ov00_0231ADE4
_02302510: .word ov00_0231AFA0
_02302514: .word ov00_0231AE08
_02302518: .word GpiFixBuddyIndices
	arm_func_end GpiDeleteBuddy

	arm_func_start GpiAppendCharToBuffer
GpiAppendCharToBuffer: ; 0x0230251C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r4, r1
	ldr r5, [r4, #8]
	ldr r6, [r4, #4]
	mov r8, r0
	mov r7, r2
	cmp r6, r5
	ldr r0, [r4]
	bne _02302568
	add r6, r6, #0x800
	add r1, r6, #1
	bl gsirealloc
	cmp r0, #0
	bne _02302568
	ldr r1, _02302590 ; =ov00_0231AFB0
	mov r0, r8
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_02302568:
	strb r7, [r0, r5]
	add r1, r5, #1
	mov r2, #0
	strb r2, [r0, r1]
	ldr r1, [r4, #8]
	add r1, r1, #1
	str r1, [r4, #8]
	stmia r4, {r0, r6}
	mov r0, r2
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02302590: .word ov00_0231AFB0
	arm_func_end GpiAppendCharToBuffer

	arm_func_start GpiAppendStringToBufferLen
GpiAppendStringToBufferLen: ; 0x02302594
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	movs r8, r2
	mov sl, r0
	mov sb, r1
	mov r7, r3
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r4, [sb, #8]
	ldr r5, [sb, #4]
	ldr r6, [sb]
	sub r0, r5, r4
	cmp r0, r7
	bge _02302600
	cmp r7, #0x800
	movlt r0, #0x800
	movge r0, r7
	add r5, r5, r0
	mov r0, r6
	add r1, r5, #1
	bl gsirealloc
	movs r6, r0
	bne _02302600
	ldr r1, _02302634 ; =ov00_0231AFB0
	mov r0, sl
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_02302600:
	mov r1, r8
	mov r2, r7
	add r0, r6, r4
	bl memcpy
	add r1, r4, r7
	mov r0, #0
	strb r0, [r6, r1]
	ldr r1, [sb, #8]
	add r1, r1, r7
	str r1, [sb, #8]
	str r5, [sb, #4]
	str r6, [sb]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_02302634: .word ov00_0231AFB0
	arm_func_end GpiAppendStringToBufferLen

	arm_func_start gpiAppendStringToBuffer
gpiAppendStringToBuffer: ; 0x02302638
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r2
	mov r6, r0
	mov r5, r1
	mov r0, r4
	bl strlen
	mov r3, r0
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl GpiAppendStringToBufferLen
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end gpiAppendStringToBuffer

	arm_func_start gpiAppendIntToBuffer
gpiAppendIntToBuffer: ; 0x02302668
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x10
	mov r4, r1
	mov r5, r0
	ldr r1, _0230269C ; =ov00_0231AFC0
	add r0, sp, #0
	bl OS_SPrintf
	add r2, sp, #0
	mov r0, r5
	mov r1, r4
	bl gpiAppendStringToBuffer
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0230269C: .word ov00_0231AFC0
	arm_func_end gpiAppendIntToBuffer

	arm_func_start GpiSendData
GpiSendData: ; 0x023026A0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r1
	mov r7, r0
	mov r1, r2
	mov r2, r3
	mov r0, r8
	mov r3, #0
	ldr r6, [sp, #0x18]
	ldr r5, [sp, #0x1c]
	ldr r4, [sp, #0x20]
	bl SocketSend
	mvn r1, #0
	cmp r0, r1
	bne _0230274C
	mov r0, r8
	bl GOAGetLastError
	mvn r2, #5
	cmp r0, r2
	subne r1, r2, #0x14
	cmpne r0, r1
	subne r1, r2, #0x46
	cmpne r0, r1
	beq _0230273C
	ldrsb r0, [r4]
	cmp r0, #0x50
	ldreqsb r0, [r4, #1]
	cmpeq r0, #0x52
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r2, _02302778 ; =ov00_0231AFC4
	mov r0, r7
	mov r1, #5
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #0
	bl GpiCallErrorCallback
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_0230273C:
	mov r0, #0
	str r0, [r5]
	str r0, [r6]
	b _02302770
_0230274C:
	cmp r0, #0
	strne r0, [r5]
	movne r0, #0
	strne r0, [r6]
	bne _02302770
	mov r0, #0
	str r0, [r5]
	mov r0, #1
	str r0, [r6]
_02302770:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02302778: .word ov00_0231AFC4
	arm_func_end GpiSendData

	arm_func_start GpiSendOrBufferChar
GpiSendOrBufferChar: ; 0x0230277C
	mov r0, #0
	bx lr
	arm_func_end GpiSendOrBufferChar

	arm_func_start GpiSendOrBufferStringLenToPeer
GpiSendOrBufferStringLenToPeer: ; 0x02302784
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #8
	mov sb, r0
	ldr r4, [sb]
	movs r6, r3
	mov r5, #0
	mov r8, r1
	mov r7, r2
	addeq sp, sp, #8
	moveq r0, r5
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldr r1, [r8, #0x34]
	ldr r0, [r8, #0x38]
	subs r0, r1, r0
	bne _02302850
	ldr r0, [r8, #0x3c]
	bl ArrayLength
	cmp r0, #0
	bne _02302850
	ldrh r1, [r8, #0xc]
	ldr r0, [r8, #8]
	bl GsUdpEngineGetPeerOutBufferFreeSpace
	sub r0, r0, #0x17
	cmp r6, r0
	bgt _02302814
	str r6, [sp]
	mov r0, #1
	str r0, [sp, #4]
	ldrh r1, [r8, #0xc]
	ldr r0, [r8, #8]
	mov r3, r7
	add r2, r4, #0x220
	bl GsUdpEngineSendMessage
	mov r5, r6
	mov r6, #0
	b _02302850
_02302814:
	ldrh r1, [r8, #0xc]
	ldr r0, [r8, #8]
	bl GsUdpEngineGetPeerOutBufferFreeSpace
	cmp r0, #0x17
	bls _02302850
	sub r5, r0, #0x17
	str r5, [sp]
	mov r0, #1
	str r0, [sp, #4]
	ldrh r1, [r8, #0xc]
	ldr r0, [r8, #8]
	mov r3, r7
	add r2, r4, #0x220
	bl GsUdpEngineSendMessage
	sub r6, r6, r5
_02302850:
	cmp r6, #0
	beq _02302878
	mov r0, sb
	mov r3, r6
	add r1, r8, #0x2c
	add r2, r7, r5
	bl GpiAppendStringToBufferLen
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_02302878:
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end GpiSendOrBufferStringLenToPeer

	arm_func_start gpiSendOrBufferString
gpiSendOrBufferString: ; 0x02302884
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r2
	mov r6, r0
	mov r5, r1
	mov r0, r4
	bl strlen
	mov r3, r0
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl GpiSendOrBufferStringLenToPeer
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end gpiSendOrBufferString

	arm_func_start GpiRecvToBuffer
GpiRecvToBuffer: ; 0x023028B4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	str r0, [sp]
	mvn r0, #0
	str r0, [sp, #8]
	sub r0, r0, #0x4b
	str r0, [sp, #0x14]
	ldr r0, [sp, #8]
	mov fp, r2
	sub r0, r0, #0x19
	str r0, [sp, #0x10]
	ldr r0, [sp, #8]
	mov r8, #0
	sub r0, r0, #5
	ldr r5, [fp, #8]
	ldmia fp, {r4, r6}
	mov sl, r1
	str r3, [sp, #4]
	mov sb, r8
	str r0, [sp, #0xc]
_02302904:
	add r0, r5, #0x800
	cmp r0, r6
	ble _02302944
	mov r6, r0
	add r1, r0, #1
	mov r0, r4
	bl gsirealloc
	movs r4, r0
	bne _02302940
	ldr r1, _023029FC ; =ov00_0231AFB0
	ldr r0, [sp]
	bl gpiSetErrorString
	add sp, sp, #0x18
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02302940:
	stmia fp, {r4, r6}
_02302944:
	mov r0, sl
	add r1, r4, r5
	sub r2, r6, r5
	mov r3, #0
	bl SocketRecv
	mov r7, r0
	ldr r0, [sp, #8]
	cmp r7, r0
	bne _023029A4
	mov r0, sl
	bl GOAGetLastError
	ldr r1, [sp, #0xc]
	cmp r0, r1
	ldrne r1, [sp, #0x10]
	cmpne r0, r1
	ldrne r1, [sp, #0x14]
	cmpne r0, r1
	beq _023029B4
	ldr r1, _02302A00 ; =ov00_0231AFEC
	ldr r0, [sp]
	bl gpiSetErrorString
	add sp, sp, #0x18
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023029A4:
	cmp r7, #0
	moveq sb, #1
	addne r5, r5, r7
	addne r8, r8, r7
_023029B4:
	mov r0, #0
	cmp r7, #0
	strb r0, [r4, r5]
	blt _023029D4
	cmp sb, #0
	bne _023029D4
	cmp r8, #0x20000
	blt _02302904
_023029D4:
	str r4, [fp]
	str r5, [fp, #8]
	ldr r0, [sp, #4]
	str r6, [fp, #4]
	str r8, [r0]
	ldr r1, [sp, #0x40]
	mov r0, #0
	str sb, [r1]
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_023029FC: .word ov00_0231AFB0
_02302A00: .word ov00_0231AFEC
	arm_func_end GpiRecvToBuffer

	arm_func_start GpiSendFromBuffer
GpiSendFromBuffer: ; 0x02302A04
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x1c
	mov sl, r0
	mov r0, r2
	ldr fp, [r2, #8]
	ldr r7, [r2, #0xc]
	ldr r8, [sp, #0x44]
	ldr r6, [r0]
	str r2, [sp, #0xc]
	mov sb, r1
	str r3, [sp, #0x10]
	subs r5, fp, r7
	mov r4, #0
	addeq sp, sp, #0x1c
	moveq r0, r4
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02302A44:
	add r0, sp, #0x18
	str r0, [sp]
	add r1, r7, r4
	add r0, sp, #0x14
	str r0, [sp, #4]
	add r2, r6, r1
	mov r0, sl
	mov r1, sb
	mov r3, r5
	str r8, [sp, #8]
	bl GpiSendData
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #0x14]
	cmp r0, #0
	subne r5, r5, r0
	addne r4, r4, r0
	cmp r0, #0
	cmpne r5, #0
	bne _02302A44
	ldr r0, [sp, #0x40]
	cmp r0, #0
	beq _02302AC4
	cmp r4, #0
	ble _02302AC8
	mov r0, r6
	add r1, r6, r4
	add r2, r5, #1
	bl memmove
	sub fp, fp, r4
	b _02302AC8
_02302AC4:
	add r7, r7, r4
_02302AC8:
	ldr r0, [sp, #0xc]
	str fp, [r0, #8]
	str r7, [r0, #0xc]
	ldr r0, [sp, #0x10]
	cmp r0, #0
	ldrne r1, [sp, #0x18]
	strne r1, [r0]
	mov r0, #0
	add sp, sp, #0x1c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GpiSendFromBuffer

	arm_func_start GpiSendBufferToPeer
GpiSendBufferToPeer: ; 0x02302AF0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	str r3, [sp, #8]
	ldr r3, [r3, #8]
	mov sl, r1
	str r3, [sp, #0xc]
	ldr r3, [sp, #8]
	ldr r1, [sp, #0xc]
	ldr r6, [r3, #0xc]
	ldr fp, [r0]
	subs r4, r1, r6
	ldr r1, [sp, #0x38]
	mov r0, r3
	str r1, [sp, #0x38]
	ldr r5, [r0]
	mov r7, #0
	mov sb, r2
	addeq sp, sp, #0x14
	moveq r0, r7
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, sl
	mov r1, sb
	bl GsUdpEngineGetPeerOutBufferFreeSpace
	sub r0, r0, #0x17
	cmp r4, r0
	bgt _02302B84
	mov r0, sl
	mov r1, sb
	str r4, [sp]
	mov r7, #1
	add r2, fp, #0x220
	add r3, r5, r6
	str r7, [sp, #4]
	bl GsUdpEngineSendMessage
	mov r7, r4
	mov r4, #0
	b _02302BD4
_02302B84:
	mov r0, sl
	mov r1, sb
	bl GsUdpEngineGetPeerOutBufferFreeSpace
	sub r8, r0, #0x17
	cmp r8, #0x17
	bls _02302BD4
	add r1, r6, r7
	add r3, r5, r1
	str r8, [sp]
	mov r1, #1
	str r1, [sp, #4]
	mov r0, sl
	mov r1, sb
	add r2, fp, #0x220
	bl GsUdpEngineSendMessage
	cmp r0, #8
	beq _02302BD4
	add r7, r7, r8
	subs r4, r4, r8
	bne _02302B84
_02302BD4:
	ldr r0, [sp, #0x3c]
	cmp r0, #0
	beq _02302C08
	cmp r7, #0
	beq _02302C0C
	mov r0, r5
	add r1, r5, r7
	add r2, r4, #1
	bl memmove
	ldr r0, [sp, #0xc]
	sub r0, r0, r7
	str r0, [sp, #0xc]
	b _02302C0C
_02302C08:
	add r6, r6, r7
_02302C0C:
	ldr r1, [sp, #0xc]
	ldr r0, [sp, #8]
	ldr r3, [sp, #8]
	str r1, [r0, #8]
	add r2, sp, #0x10
	mov r0, sl
	mov r1, sb
	str r6, [r3, #0xc]
	bl GsUdpEngineGetPeerState
	ldr r0, [sp, #0x10]
	cmp r0, #3
	ldreq r0, [sp, #0x38]
	moveq r1, #1
	ldrne r0, [sp, #0x38]
	movne r1, #0
	str r1, [r0]
	mov r0, #0
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end GpiSendBufferToPeer

	arm_func_start gpiReadMessageFromBuffer
gpiReadMessageFromBuffer: ; 0x02302C58
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r5, r2
	mov r0, #0
	mov r6, r1
	str r0, [r5]
	ldr r1, [r6, #8]
	mov r7, r3
	cmp r1, #5
	addlt sp, sp, #0x10
	ldmltia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r6]
	mov r1, #0xa
	bl strchr
	movs r4, r0
	beq _02302D7C
	ldr r1, _02302D88 ; =ov00_0231B018
	sub r0, r4, #5
	mov r2, #5
	bl strncmp
	cmp r0, #0
	addne sp, sp, #0x10
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, #0
	strb r0, [r4]
	ldr r0, [r6]
	ldr r1, _02302D8C ; =ov00_0231B020
	add r2, sp, #0
	mov r3, #0x10
	bl GpiValueForKey
	cmp r0, #0
	addeq sp, sp, #0x10
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	add r0, sp, #0
	bl atoi
	str r0, [r7]
	ldr r0, [r6]
	ldr r1, _02302D90 ; =ov00_0231B024
	add r2, sp, #0
	mov r3, #0x10
	bl GpiValueForKey
	cmp r0, #0
	addeq sp, sp, #0x10
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	add r0, sp, #0
	bl atoi
	ldr r2, [r6]
	add r1, r0, #1
	sub r2, r4, r2
	ldr r3, [r6, #8]
	add r2, r1, r2
	cmp r3, r2
	ble _02302D74
	ldrsb r2, [r4, r1]
	cmp r2, #0
	addne sp, sp, #0x10
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	add r3, r4, #1
	ldr r2, [sp, #0x28]
	str r3, [r5]
	str r0, [r2]
	ldr r0, [r6]
	sub r0, r4, r0
	add r0, r1, r0
	add r0, r0, #1
	str r0, [r6, #0xc]
	b _02302D7C
_02302D74:
	mov r0, #0xa
	strb r0, [r4]
_02302D7C:
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02302D88: .word ov00_0231B018
_02302D8C: .word ov00_0231B020
_02302D90: .word ov00_0231B024
	arm_func_end gpiReadMessageFromBuffer

	arm_func_start gpiClipBufferToPosition
gpiClipBufferToPosition: ; 0x02302D94
	stmdb sp!, {r4, lr}
	movs r4, r1
	ldrne r0, [r4]
	cmpne r0, #0
	ldrne r1, [r4, #0xc]
	cmpne r1, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #8]
	subs r2, r0, r1
	str r2, [r4, #8]
	beq _02302DD4
	ldr r0, [r4]
	ldr r1, [r4, #0xc]
	add r1, r0, r1
	bl memmove
_02302DD4:
	ldr r2, [r4]
	ldr r1, [r4, #8]
	mov r0, #0
	strb r0, [r2, r1]
	str r0, [r4, #0xc]
	ldmia sp!, {r4, pc}
	arm_func_end gpiClipBufferToPosition

	arm_func_start GpiCallErrorCallback
GpiCallErrorCallback: ; 0x02302DEC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r4, r0
	mov r6, r2
	cmp r6, #1
	ldr r5, [r4]
	moveq r0, #1
	streq r0, [r5, #0x5bc]
	mov r7, r1
	ldr r1, [r5, #0x1a8]
	ldr r0, [r5, #0x1ac]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	cmp r1, #0
	addeq sp, sp, #0x10
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, #0x10
	bl gsimalloc
	movs r3, r0
	beq _02302E4C
	str r7, [r3]
	str r6, [r3, #0xc]
	ldr r0, [r5, #0x5b8]
	stmib r3, {r0, r5}
_02302E4C:
	mov r2, #0
	str r2, [sp]
	mov r2, #1
	add r1, sp, #8
	str r2, [sp, #4]
	mov r0, r4
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GpiCallErrorCallback

	arm_func_start GpiAddCallback
GpiAddCallback: ; 0x02302E74
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r0, #0x18
	mov r5, r3
	ldr r4, [r6]
	bl gsimalloc
	cmp r0, #0
	bne _02302EB4
	ldr r1, _02302F14 ; =ov00_0231B02C
	mov r0, r6
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r4, r5, r6, lr}
	add sp, sp, #0x10
	bx lr
_02302EB4:
	ldr r1, [sp, #0x14]
	ldr r2, [sp, #0x18]
	str r1, [r0]
	ldr r1, [sp, #0x20]
	stmib r0, {r2, r5}
	cmp r1, #0
	ldrne r1, [r1, #0x18]
	ldr r2, [sp, #0x24]
	moveq r1, #0
	str r1, [r0, #0x10]
	mov r1, #0
	str r2, [r0, #0xc]
	str r1, [r0, #0x14]
	ldr r1, [r4, #0x5d8]
	cmp r1, #0
	streq r0, [r4, #0x5d8]
	ldr r1, [r4, #0x5dc]
	cmp r1, #0
	strne r0, [r1, #0x14]
	str r0, [r4, #0x5dc]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, lr}
	add sp, sp, #0x10
	bx lr
	.align 2, 0
_02302F14: .word ov00_0231B02C
	arm_func_end GpiAddCallback

	arm_func_start GpiCallCallback
GpiCallCallback: ; 0x02302F18
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r4, r1
	ldr r1, [r4, #8]
	ldr r2, [r4, #4]
	ldr r3, [r4]
	mov r5, r0
	blx r3
	ldr r0, [r4, #0xc]
	cmp r0, #2
	bne _02302F5C
	ldr r0, [r4, #8]
	ldr r0, [r0, #8]
	bl gsifree
	ldr r0, [r4, #8]
	mov r1, #0
	str r1, [r0, #8]
	b _02303194
_02302F5C:
	cmp r0, #0xb
	bne _02302F80
	ldr r0, [r4, #8]
	ldr r0, [r0, #8]
	bl gsifree
	ldr r0, [r4, #8]
	mov r1, #0
	str r1, [r0, #8]
	b _02303194
_02302F80:
	cmp r0, #3
	bne _02303000
	ldr r7, [r4, #8]
	mov r6, #0
	ldr r0, [r7, #0x38]
	cmp r0, #0
	ble _02302FDC
	mov r5, r6
	mov r8, r6
_02302FA4:
	ldr r0, [r7, #0x3c]
	ldr r0, [r0, r6, lsl #2]
	bl gsifree
	ldr r0, [r7, #0x3c]
	str r5, [r0, r6, lsl #2]
	ldr r0, [r7, #0x40]
	ldr r0, [r0, r6, lsl #2]
	bl gsifree
	ldr r0, [r7, #0x40]
	str r8, [r0, r6, lsl #2]
	ldr r0, [r7, #0x38]
	add r6, r6, #1
	cmp r6, r0
	blt _02302FA4
_02302FDC:
	ldr r0, [r7, #0x3c]
	bl gsifree
	mov r0, #0
	str r0, [r7, #0x3c]
	ldr r0, [r7, #0x40]
	bl gsifree
	mov r0, #0
	str r0, [r7, #0x40]
	b _02303194
_02303000:
	cmp r0, #4
	bne _02303020
	ldr r5, [r4, #8]
	ldr r0, [r5, #0xc]
	bl gsifree
	mov r0, #0
	str r0, [r5, #0xc]
	b _02303194
_02303020:
	cmp r0, #7
	bne _02303048
	ldr r5, [r4, #8]
	ldr r0, [r5, #0x10]
	cmp r0, #0
	beq _02303194
	bl gsifree
	mov r0, #0
	str r0, [r5, #0x10]
	b _02303194
_02303048:
	cmp r0, #8
	bne _02303070
	ldr r5, [r4, #8]
	ldr r0, [r5, #8]
	cmp r0, #0
	beq _02303194
	bl gsifree
	mov r0, #0
	str r0, [r5, #8]
	b _02303194
_02303070:
	cmp r0, #9
	bne _023030C8
	ldr r6, [r4, #8]
	mov r5, #0
	ldr r0, [r6, #4]
	cmp r0, #0
	ble _023030B4
	mov r7, r5
_02303090:
	ldr r0, [r6, #8]
	ldr r0, [r0, r5, lsl #2]
	bl gsifree
	ldr r0, [r6, #8]
	str r7, [r0, r5, lsl #2]
	ldr r0, [r6, #4]
	add r5, r5, #1
	cmp r5, r0
	blt _02303090
_023030B4:
	ldr r0, [r6, #8]
	bl gsifree
	mov r0, #0
	str r0, [r6, #8]
	b _02303194
_023030C8:
	cmp r0, #0xc
	bne _023030E8
	ldr r1, [r4, #8]
	mov r0, r5
	ldr r1, [r1]
	mov r2, #0
	bl GpiDeleteBuddy
	b _02303194
_023030E8:
	cmp r0, #0xd
	bne _02303110
	ldr r5, [r4, #8]
	ldr r0, [r5, #8]
	cmp r0, #0
	beq _02303194
	bl gsifree
	mov r0, #0
	str r0, [r5, #8]
	b _02303194
_02303110:
	cmp r0, #0xe
	bne _02303194
	ldr r6, [r4, #8]
	ldr r0, [r6, #0xc]
	cmp r0, #0
	beq _02303194
	cmp r0, #0
	mov r7, #0
	ble _02303174
	mov r5, r7
	mov r8, r7
_0230313C:
	ldr r0, [r6, #4]
	ldr r0, [r0, r7, lsl #2]
	bl gsifree
	ldr r0, [r6, #4]
	str r5, [r0, r7, lsl #2]
	ldr r0, [r6, #8]
	ldr r0, [r0, r7, lsl #2]
	bl gsifree
	ldr r0, [r6, #8]
	str r8, [r0, r7, lsl #2]
	ldr r0, [r6, #0xc]
	add r7, r7, #1
	cmp r7, r0
	blt _0230313C
_02303174:
	ldr r0, [r6, #4]
	bl gsifree
	mov r0, #0
	str r0, [r6, #4]
	ldr r0, [r6, #8]
	bl gsifree
	mov r0, #0
	str r0, [r6, #8]
_02303194:
	ldr r0, [r4, #8]
	bl gsifree
	mov r1, #0
	mov r0, r4
	str r1, [r4, #8]
	bl gsifree
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end GpiCallCallback

	arm_func_start GpiProcessCallbacks
GpiProcessCallbacks: ; 0x023031B0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov sl, r0
	movs sb, r1
	ldr r4, [sl]
	beq _0230324C
	ldr r5, [r4, #0x5d8]
	ldr r6, [r4, #0x5dc]
	mov r7, #0
	str r7, [r4, #0x5d8]
	mov r1, r5
	str r7, [r4, #0x5dc]
	cmp r5, #0
	beq _0230322C
_023031E4:
	ldr r0, [r1, #0x10]
	ldr r8, [r1, #0x14]
	cmp r0, sb
	ldrne r0, [r1, #0xc]
	cmpne r0, #1
	bne _0230321C
	mov r0, sl
	cmp r7, #0
	strne r8, [r7, #0x14]
	moveq r5, r8
	cmp r6, r1
	moveq r6, r7
	bl GpiCallCallback
	b _02303220
_0230321C:
	mov r7, r1
_02303220:
	mov r1, r8
	cmp r8, #0
	bne _023031E4
_0230322C:
	ldr r0, [r4, #0x5d8]
	cmp r0, #0
	ldrne r0, [r4, #0x5dc]
	strne r5, [r0, #0x14]
	streq r5, [r4, #0x5d8]
	str r6, [r4, #0x5dc]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_0230324C:
	ldr r1, [r4, #0x5d8]
	cmp r1, #0
	beq _02303290
	mov r5, #0
_0230325C:
	str r5, [r4, #0x5d8]
	str r5, [r4, #0x5dc]
	cmp r1, #0
	beq _02303284
_0230326C:
	ldr r6, [r1, #0x14]
	mov r0, sl
	bl GpiCallCallback
	mov r1, r6
	cmp r6, #0
	bne _0230326C
_02303284:
	ldr r1, [r4, #0x5d8]
	cmp r1, #0
	bne _0230325C
_02303290:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end GpiProcessCallbacks

	arm_func_start randomString
randomString: ; 0x02303298
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r8, r1
	mov sb, r0
	cmp r8, #0
	mov r7, #0
	ble _023032EC
	ldr r6, _023032F8 ; =ov00_0231B07C
	ldr r5, _023032FC ; =0x08421085
	mov r4, #0x3e
_023032BC:
	bl rand
	umull r1, r2, r0, r5
	sub r1, r0, r2
	add r2, r2, r1, lsr #1
	mov r2, r2, lsr #5
	umull r1, r2, r4, r2
	sub r2, r0, r1
	ldrsb r0, [r6, r2]
	strb r0, [sb, r7]
	add r7, r7, #1
	cmp r7, r8
	blt _023032BC
_023032EC:
	mov r0, #0
	strb r0, [sb, r7]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_023032F8: .word ov00_0231B07C
_023032FC: .word 0x08421085
	arm_func_end randomString

	arm_func_start GpiStartConnect
GpiStartConnect: ; 0x02303300
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x24
	mov r7, r0
	ldr r4, [r7]
	mov r6, r1
	ldr r1, _0230362C ; =ov00_0231B0BC
	add r0, r4, #0x220
	mov r2, #0x10
	bl strncpy
	bl GsUdpEngineIsInitialized
	cmp r0, #0
	bne _0230340C
	mov r1, #0
	str r1, [sp]
	str r1, [sp, #4]
	str r1, [sp, #8]
	str r1, [sp, #0xc]
	ldr r5, _02303630 ; =0x00001964
	str r1, [sp, #0x10]
	str r1, [sp, #0x14]
	mov r0, r5
	mov r2, r1
	mov r3, r1
	str r1, [sp, #0x18]
	bl GsUdpEngineInitialize
	cmp r0, #0
	beq _023033F8
	mov sb, #0
	add r8, r5, #0x64
	b _023033B4
_02303378:
	str sb, [sp]
	str sb, [sp, #4]
	str sb, [sp, #8]
	add r0, r5, #1
	str sb, [sp, #0xc]
	mov r0, r0, lsl #0x10
	str sb, [sp, #0x10]
	mov r5, r0, lsr #0x10
	str sb, [sp, #0x14]
	mov r0, r5
	mov r1, sb
	mov r2, sb
	mov r3, sb
	str sb, [sp, #0x18]
	bl GsUdpEngineInitialize
_023033B4:
	cmp r0, #0
	beq _023033C4
	cmp r5, r8
	blo _02303378
_023033C4:
	cmp r0, #0
	beq _023033F8
	ldr r2, _02303634 ; =ov00_0231B0C8
	mov r0, r7
	mov r1, #8
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x24
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_023033F8:
	ldr r0, [r4, #0x10c]
	cmp r0, #0
	addeq r0, r4, #0x200
	streqh r5, [r0, #0x30]
	b _02303418
_0230340C:
	bl GsUdpEngineGetLocalPort
	add r1, r4, #0x200
	strh r0, [r1, #0x30]
_02303418:
	ldr r0, _02303638 ; =GpiPeerLeftCallback
	ldr r1, _0230363C ; =GpiPeerPingReplyCallback
	str r0, [sp]
	ldr r0, _02303640 ; =GpiPeerMessageCallback
	str r1, [sp, #4]
	str r0, [sp, #8]
	add r0, r4, #0x220
	ldr r3, _02303644 ; =GpiPeerAcceptedCallback
	mov r1, r0
	mov r2, #0
	str r7, [sp, #0xc]
	bl GsUdpEngineAddMsgHandler
	cmp r0, #0
	beq _0230347C
	ldr r2, _02303648 ; =ov00_0231B0F0
	mov r0, r7
	mov r1, #8
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x24
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_0230347C:
	ldr r0, [r4, #0x10c]
	mov r2, #0
	cmp r0, #0
	addne r0, r4, #0x200
	movne r1, #0
	strneh r1, [r0, #0x30]
	mov r0, #2
	mov r1, #1
	bl SocketCreate
	mvn r1, #0
	str r0, [r4, #0x1f0]
	cmp r0, r1
	bne _023034DC
	ldr r2, _0230364C ; =ov00_0231B11C
	mov r0, r7
	mov r1, #5
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x24
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_023034DC:
	mov r1, #0
	bl SetSockBlocking
	cmp r0, #0
	bne _02303518
	ldr r2, _02303650 ; =ov00_0231B144
	mov r0, r7
	mov r1, #5
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x24
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02303518:
	add r3, sp, #0x1c
	mov r2, #0
	ldr r0, _02303654 ; =ov00_0231B03C
	str r2, [r3]
	mov r1, #2
	str r2, [r3, #4]
	strb r1, [sp, #0x1d]
	bl inet_addr
	mvn r1, #0
	cmp r0, r1
	bne _02303594
	ldr r0, _02303654 ; =ov00_0231B03C
	bl SOC_GetHostByName
	cmp r0, #0
	bne _02303580
	ldr r2, _02303658 ; =ov00_0231B178
	mov r0, r7
	mov r1, #5
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x24
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02303580:
	ldr r0, [r0, #0xc]
	ldr r0, [r0]
	ldr r0, [r0]
	str r0, [sp, #0x20]
	b _023035A0
_02303594:
	ldr r0, _02303654 ; =ov00_0231B03C
	bl inet_addr
	str r0, [sp, #0x20]
_023035A0:
	ldr r0, _0230365C ; =0x0000CC74
	add r1, sp, #0x1c
	strh r0, [sp, #0x1e]
	ldr r0, [r4, #0x1f0]
	mov r2, #8
	bl SocketConnect
	mvn r1, #0
	cmp r0, r1
	bne _02303614
	ldr r0, [r4, #0x1f0]
	bl GOAGetLastError
	mvn r2, #5
	cmp r0, r2
	subne r1, r2, #0x14
	cmpne r0, r1
	subne r1, r2, #0x46
	cmpne r0, r1
	beq _02303614
	ldr r2, _02303660 ; =ov00_0231B1AC
	mov r0, r7
	mov r1, #5
	bl GpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x24
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02303614:
	mov r0, #1
	str r0, [r6, #0x14]
	str r0, [r4, #0x1f4]
	mov r0, #0
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_0230362C: .word ov00_0231B0BC
_02303630: .word 0x00001964
_02303634: .word ov00_0231B0C8
_02303638: .word GpiPeerLeftCallback
_0230363C: .word GpiPeerPingReplyCallback
_02303640: .word GpiPeerMessageCallback
_02303644: .word GpiPeerAcceptedCallback
_02303648: .word ov00_0231B0F0
_0230364C: .word ov00_0231B11C
_02303650: .word ov00_0231B144
_02303654: .word ov00_0231B03C
_02303658: .word ov00_0231B178
_0230365C: .word 0x0000CC74
_02303660: .word ov00_0231B1AC
	arm_func_end GpiStartConnect

	arm_func_start GpiConnect
GpiConnect: ; 0x02303664
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x10
	mov r8, r0
	ldr r4, [r8]
	mov r7, r1
	ldr r1, [r4, #0x1f4]
	mov r6, r2
	mov r5, r3
	cmp r1, #4
	bne _0230369C
	bl GpiReset
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
_0230369C:
	ldr r0, [r4, #0x1f4]
	cmp r0, #0
	beq _023036C0
	ldr r1, _02303858 ; =ov00_0231B1D4
	mov r0, r8
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #2
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_023036C0:
	mov r3, #1
	mov r1, r7
	add r0, r4, #0x110
	mov r2, #0x1f
	str r3, [r4, #0x10c]
	bl strzcpy_gsi
	add r0, r4, #0x2f
	mov r1, r6
	add r0, r0, #0x100
	mov r2, #0x15
	bl strzcpy_gsi
	mov r1, r5
	add r0, r4, #0x144
	mov r2, #0x33
	bl strzcpy_gsi
	add r0, r4, #0x77
	ldr r1, [sp, #0x28]
	add r0, r0, #0x100
	mov r2, #0x1f
	bl strzcpy_gsi
	add r0, r4, #0x144
	bl _strlwr
	mov r0, #0x308
	bl gsimalloc
	movs r4, r0
	bne _02303740
	ldr r1, _0230385C ; =ov00_0231B1E8
	mov r0, r8
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_02303740:
	mov r1, #0
	mov r2, #0x308
	bl memset
	ldr r0, [sp, #0x3c]
	ldr r1, [sp, #0x2c]
	str r0, [r4, #0x304]
	ldrsb r0, [r1]
	cmp r0, #0
	ldrne r0, [sp, #0x30]
	ldrnesb r0, [r0]
	cmpne r0, #0
	beq _02303790
	add r0, r4, #0xc2
	mov r2, #0x100
	bl strzcpy_gsi
	add r0, r4, #0xc2
	ldr r1, [sp, #0x30]
	add r0, r0, #0x100
	mov r2, #0x100
	bl strzcpy_gsi
_02303790:
	ldr r1, [sp, #0x34]
	cmp r1, #0
	beq _023037AC
	add r0, r4, #0xc2
	add r0, r0, #0x200
	mov r2, #0x41
	bl strzcpy_gsi
_023037AC:
	ldr r1, [sp, #0x40]
	ldr r0, [sp, #0x44]
	str r1, [sp]
	str r0, [sp, #4]
	ldr r5, [sp, #0x48]
	add r3, sp, #0xc
	mov r0, r8
	mov r2, r4
	mov r1, #0
	str r5, [sp, #8]
	bl GpiAddOperation
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r1, [sp, #0xc]
	mov r0, r8
	bl GpiStartConnect
	movs r4, r0
	beq _02303824
	ldr r1, [sp, #0xc]
	mov r0, r8
	str r4, [r1, #0x1c]
	ldr r1, [sp, #0xc]
	bl GpiFailedOpCallback
	mov r0, r8
	mov r1, #0
	bl GpiDisconnect
	add sp, sp, #0x10
	mov r0, r4
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_02303824:
	ldr r1, [sp, #0xc]
	ldr r0, [r1, #8]
	cmp r0, #0
	beq _0230384C
	ldr r1, [r1, #0x18]
	mov r0, r8
	bl GpiProcess
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
_0230384C:
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02303858: .word ov00_0231B1D4
_0230385C: .word ov00_0231B1E8
	arm_func_end GpiConnect

	arm_func_start GpiSendLogin
GpiSendLogin: ; 0x02303860
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x294
	mov r5, r1
	mov r6, r0
	add r0, r5, #0x80
	mov r1, #0x20
	ldr r4, [r6]
	bl randomString
	add r0, r5, #0x100
	ldrsb r0, [r0, #0xc2]
	cmp r0, #0
	addne r0, r5, #0xc2
	addeq r0, r4, #0x77
	add r7, r0, #0x100
	mov r0, r7
	bl strlen
	mov r1, r0
	mov r0, r7
	add r2, r5, #0xa1
	bl MD5Digest
	ldr r2, [r4, #0x1a4]
	cmp r2, #0
	beq _023038CC
	ldr r1, _02303C30 ; =ov00_0231B1F8
	add r0, sp, #0x14
	bl OS_SPrintf
	b _023038DC
_023038CC:
	ldr r0, _02303C34 ; =ov00_0231B1FC
	add r1, sp, #0x14
	ldrb r0, [r0]
	strb r0, [r1]
_023038DC:
	ldrsb r0, [r5, #0xc2]
	cmp r0, #0
	addne r0, r5, #0xc2
	bne _02303934
	add r0, r4, #0x100
	ldrsb r0, [r0, #0x2f]
	add r2, sp, #0x14
	cmp r0, #0
	add r0, sp, #0x40
	beq _0230391C
	add r3, r4, #0x2f
	ldr r1, _02303C38 ; =ov00_0231B200
	add r3, r3, #0x100
	bl OS_SPrintf
	add r0, sp, #0x40
	b _02303934
_0230391C:
	ldr r1, _02303C3C ; =ov00_0231B208
	add ip, r4, #0x144
	add r3, r4, #0x110
	str ip, [sp]
	bl OS_SPrintf
	add r0, sp, #0x40
_02303934:
	str r0, [sp]
	add r0, r5, #0x80
	str r0, [sp, #4]
	ldr r1, _02303C40 ; =ov00_0231B210
	ldr r3, _02303C44 ; =ov00_0231B220
	add r0, sp, #0x92
	str r5, [sp, #8]
	add r2, r5, #0xa1
	str r2, [sp, #0xc]
	bl OS_SPrintf
	add r0, sp, #0x92
	bl strlen
	mov r1, r0
	add r0, sp, #0x92
	add r2, sp, #0x1f
	bl MD5Digest
	ldr r0, [r4, #0x100]
	cmp r0, #0
	beq _023039B4
	add r3, sp, #0x10
	mov r0, r6
	add r1, r4, #0x110
	add r2, r4, #0x144
	bl gpiFindProfileByUser
	ldr r0, [sp, #0x10]
	cmp r0, #0
	beq _023039B4
	ldr r0, [r0, #4]
	str r0, [r4, #0x19c]
	ldr r0, [sp, #0x10]
	ldr r0, [r0]
	str r0, [r4, #0x1a0]
_023039B4:
	ldr r2, _02303C48 ; =ov00_0231B254
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _02303C4C ; =ov00_0231B25C
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	add r2, r5, #0x80
	bl gpiAppendStringToBuffer
	ldrsb r0, [r5, #0xc2]
	cmp r0, #0
	beq _02303A14
	ldr r2, _02303C50 ; =ov00_0231B268
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	add r2, r5, #0xc2
	bl gpiAppendStringToBuffer
	b _02303A8C
_02303A14:
	add r0, r4, #0x100
	ldrsb r0, [r0, #0x2f]
	cmp r0, #0
	beq _02303A4C
	ldr r2, _02303C54 ; =ov00_0231B274
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	add r2, r4, #0x2f
	mov r0, r6
	add r1, r4, #0x210
	add r2, r2, #0x100
	bl gpiAppendStringToBuffer
	b _02303A8C
_02303A4C:
	ldr r2, _02303C58 ; =ov00_0231B284
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	add r2, r4, #0x110
	bl gpiAppendStringToBuffer
	ldr r2, _02303C5C ; =ov00_0231B28C
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	add r2, r4, #0x144
	bl gpiAppendStringToBuffer
_02303A8C:
	ldr r0, [r4, #0x19c]
	cmp r0, #0
	beq _02303AB8
	ldr r2, _02303C60 ; =ov00_0231B290
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x19c]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
_02303AB8:
	ldr r0, [r4, #0x1a0]
	cmp r0, #0
	beq _02303AE4
	ldr r2, _02303C64 ; =ov00_0231B29C
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x1a0]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
_02303AE4:
	ldr r2, _02303C68 ; =ov00_0231B2A8
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x1a4]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02303C6C ; =ov00_0231B2B4
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	add r2, sp, #0x1f
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r0, [r4, #0x10c]
	cmp r0, #1
	bne _02303B40
	ldr r2, _02303C70 ; =ov00_0231B2C0
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
_02303B40:
	ldr r2, _02303C74 ; =ov00_0231B2CC
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	add r0, r4, #0x200
	ldrh r2, [r0, #0x30]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02303C78 ; =ov00_0231B2D4
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x608]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02303C7C ; =ov00_0231B2E0
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02303C80 ; =ov00_02328804
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02303C84 ; =ov00_0231B2EC
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, [r4, #0x60c]
	bl gpiAppendIntToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02303C88 ; =ov00_0231B2FC
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	mov r2, #3
	bl gpiAppendIntToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02303C8C ; =ov00_0231B30C
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, [r4, #0x62c]
	bl gpiAppendIntToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02303C90 ; =ov00_0231B314
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02303C94 ; =ov00_0231B31C
	bl gpiAppendStringToBuffer
	mov r0, #0
	add sp, sp, #0x294
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_02303C30: .word ov00_0231B1F8
_02303C34: .word ov00_0231B1FC
_02303C38: .word ov00_0231B200
_02303C3C: .word ov00_0231B208
_02303C40: .word ov00_0231B210
_02303C44: .word ov00_0231B220
_02303C48: .word ov00_0231B254
_02303C4C: .word ov00_0231B25C
_02303C50: .word ov00_0231B268
_02303C54: .word ov00_0231B274
_02303C58: .word ov00_0231B284
_02303C5C: .word ov00_0231B28C
_02303C60: .word ov00_0231B290
_02303C64: .word ov00_0231B29C
_02303C68: .word ov00_0231B2A8
_02303C6C: .word ov00_0231B2B4
_02303C70: .word ov00_0231B2C0
_02303C74: .word ov00_0231B2CC
_02303C78: .word ov00_0231B2D4
_02303C7C: .word ov00_0231B2E0
_02303C80: .word ov00_02328804
_02303C84: .word ov00_0231B2EC
_02303C88: .word ov00_0231B2FC
_02303C8C: .word ov00_0231B30C
_02303C90: .word ov00_0231B314
_02303C94: .word ov00_0231B31C
	arm_func_end GpiSendLogin

	arm_func_start GpiSendNewuser
GpiSendNewuser: ; 0x02303C98
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc8
	mov sl, r0
	ldr r5, [sl]
	mov sb, r1
	add r0, r5, #0x77
	add r1, sp, #0
	add r0, r0, #0x100
	bl PasswordEncryptString
	ldr r2, _02303EA8 ; =ov00_0231B324
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _02303EAC ; =ov00_0231B330
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r5, #0x210
	add r2, r5, #0x144
	bl gpiAppendStringToBuffer
	ldr r2, _02303EB0 ; =ov00_0231B338
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r5, #0x210
	add r2, r5, #0x110
	bl gpiAppendStringToBuffer
	ldr r2, _02303EB4 ; =ov00_0231B340
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r5, #0x210
	add r2, sp, #0
	bl gpiAppendStringToBuffer
	ldr r2, _02303EB8 ; =ov00_0231B2D4
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r5, #0x608]
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02303EBC ; =ov00_0231B2E0
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _02303EC0 ; =ov00_02328804
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _02303EC4 ; =ov00_0231B2EC
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r5, #0x60c]
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02303EC8 ; =ov00_0231B274
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	add r2, r5, #0x2f
	mov r0, sl
	add r1, r5, #0x210
	add r2, r2, #0x100
	bl gpiAppendStringToBuffer
	add r0, sb, #0x200
	ldrsb r0, [r0, #0xc2]
	cmp r0, #0
	beq _02303E5C
	add r0, sb, #0xc2
	add r0, r0, #0x200
	bl strlen
	mov r7, r0
	ldr r0, _02303ECC ; =0x79707367
	bl Util_RandSeed
	cmp r7, #0
	mov r6, #0
	bls _02303E20
	add r8, sp, #0x87
	mov r4, r6
	mov fp, #0xff
_02303DF0:
	mov r0, r4
	mov r1, fp
	bl Util_RandInt
	add r1, sb, r6
	add r1, r1, #0x200
	add r6, r6, #1
	ldrsb r1, [r1, #0xc2]
	mov r0, r0, lsl #0x18
	cmp r6, r7
	eor r0, r1, r0, asr #24
	strb r0, [r8], #1
	blo _02303DF0
_02303E20:
	add r0, sp, #0x87
	mov r4, #0
	add r1, sp, #0x2d
	mov r2, r7
	mov r3, #1
	strb r4, [r0, r6]
	bl B64Encode
	ldr r2, _02303ED0 ; =ov00_0231B350
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	add r2, sp, #0x2d
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
_02303E5C:
	ldr r2, _02303ED4 ; =ov00_0231B2A8
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r5, #0x1a4]
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02303ED8 ; =ov00_0231B314
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _02303EDC ; =ov00_0231B31C
	mov r0, sl
	add r1, r5, #0x210
	bl gpiAppendStringToBuffer
	mov r0, #0
	add sp, sp, #0xc8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02303EA8: .word ov00_0231B324
_02303EAC: .word ov00_0231B330
_02303EB0: .word ov00_0231B338
_02303EB4: .word ov00_0231B340
_02303EB8: .word ov00_0231B2D4
_02303EBC: .word ov00_0231B2E0
_02303EC0: .word ov00_02328804
_02303EC4: .word ov00_0231B2EC
_02303EC8: .word ov00_0231B274
_02303ECC: .word 0x79707367
_02303ED0: .word ov00_0231B350
_02303ED4: .word ov00_0231B2A8
_02303ED8: .word ov00_0231B314
_02303EDC: .word ov00_0231B31C
	arm_func_end GpiSendNewuser

	arm_func_start GpiProcessConnect
GpiProcessConnect: ; 0x02303EE0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x2ac
	mov r6, r2
	mov r8, r0
	mov r7, r1
	mov r1, r6
	mov r2, #0
	ldr r5, [r8]
	bl GpiCheckForError
	cmp r0, #0
	beq _02303FA0
	ldr r2, [r5, #0x5b8]
	ldr r0, _02304558 ; =0x00000106
	cmp r2, r0
	bne _02303F40
	ldr r1, [r5, #0x1a0]
	cmp r1, #0
	beq _02303F40
	mov r0, r8
	bl GpiRemoveProfileByID
	mov r0, #0
	str r0, [r5, #0x19c]
	str r0, [r5, #0x1a0]
	b _02303F74
_02303F40:
	ldr r0, _0230455C ; =0x00000201
	cmp r2, r0
	bne _02303F74
	ldr r1, _02304560 ; =ov00_0231B35C
	add r2, sp, #0xab
	mov r0, r6
	mov r3, #0x200
	bl GpiValueForKey
	cmp r0, #0
	beq _02303F74
	add r0, sp, #0xab
	bl atoi
	str r0, [r5, #0x1a0]
_02303F74:
	ldr r1, [r5, #0x5b8]
	mov r0, r8
	mov r2, r5
	bl GpiSetError
	mov r0, r8
	mov r1, #4
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02303FA0:
	ldr r0, [r7, #0x14]
	ldr r4, [r7, #4]
	cmp r0, #1
	beq _02303FC4
	cmp r0, #2
	beq _023041AC
	cmp r0, #3
	beq _0230409C
	b _0230454C
_02303FC4:
	ldr r1, _02304564 ; =ov00_0231B364
	mov r0, r6
	mov r2, #5
	bl strncmp
	cmp r0, #0
	beq _02304008
	ldr r2, _02304568 ; =ov00_0231B36C
	mov r0, r8
	mov r1, #1
	bl GpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02304008:
	ldr r1, _0230456C ; =ov00_0231B25C
	mov r0, r6
	mov r2, r4
	mov r3, #0x80
	bl GpiValueForKey
	cmp r0, #0
	bne _02304050
	ldr r2, _02304568 ; =ov00_0231B36C
	mov r0, r8
	mov r1, #1
	bl GpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02304050:
	ldr r0, [r4, #0x304]
	mov r1, r4
	cmp r0, #0
	mov r0, r8
	beq _02304080
	bl GpiSendNewuser
	cmp r0, #0
	addne sp, sp, #0x2ac
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov r0, #3
	str r0, [r7, #0x14]
	b _0230454C
_02304080:
	bl GpiSendLogin
	cmp r0, #0
	addne sp, sp, #0x2ac
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov r0, #2
	str r0, [r7, #0x14]
	b _0230454C
_0230409C:
	ldr r1, _02304570 ; =ov00_0231B39C
	mov r0, r6
	mov r2, #5
	bl strncmp
	cmp r0, #0
	beq _023040E0
	ldr r2, _02304568 ; =ov00_0231B36C
	mov r0, r8
	mov r1, #1
	bl GpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_023040E0:
	ldr r1, _02304574 ; =ov00_0231B290
	add r2, sp, #0xab
	mov r0, r6
	mov r3, #0x200
	bl GpiValueForKey
	cmp r0, #0
	bne _02304128
	ldr r2, _02304578 ; =ov00_0231B3A4
	mov r0, r8
	mov r1, #1
	bl GpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02304128:
	add r0, sp, #0xab
	bl atoi
	str r0, [r5, #0x19c]
	ldr r1, _0230457C ; =ov00_0231B29C
	add r2, sp, #0xab
	mov r0, r6
	mov r3, #0x200
	bl GpiValueForKey
	cmp r0, #0
	bne _0230417C
	ldr r2, _02304578 ; =ov00_0231B3A4
	mov r0, r8
	mov r1, #1
	bl GpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_0230417C:
	add r0, sp, #0xab
	bl atoi
	str r0, [r5, #0x1a0]
	mov r0, r8
	mov r1, r4
	bl GpiSendLogin
	cmp r0, #0
	addne sp, sp, #0x2ac
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov r0, #2
	str r0, [r7, #0x14]
	b _0230454C
_023041AC:
	ldr r1, _02304580 ; =ov00_0231B3D4
	mov r0, r6
	mov r2, #5
	bl strncmp
	cmp r0, #0
	beq _023041F0
	ldr r2, _02304568 ; =ov00_0231B36C
	mov r0, r8
	mov r1, #1
	bl GpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_023041F0:
	ldr r1, _02304584 ; =ov00_0231B3DC
	add r2, sp, #0xab
	mov r0, r6
	mov r3, #0x200
	bl GpiValueForKey
	cmp r0, #0
	bne _02304238
	ldr r2, _02304578 ; =ov00_0231B3A4
	mov r0, r8
	mov r1, #1
	bl GpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02304238:
	add r0, sp, #0xab
	bl atoi
	str r0, [r5, #0x198]
	ldr r1, _02304574 ; =ov00_0231B290
	add r2, sp, #0xab
	mov r0, r6
	mov r3, #0x200
	bl GpiValueForKey
	cmp r0, #0
	bne _0230428C
	ldr r2, _02304578 ; =ov00_0231B3A4
	mov r0, r8
	mov r1, #1
	bl GpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_0230428C:
	add r0, sp, #0xab
	bl atoi
	str r0, [r5, #0x19c]
	ldr r1, _0230457C ; =ov00_0231B29C
	add r2, sp, #0xab
	mov r0, r6
	mov r3, #0x200
	bl GpiValueForKey
	cmp r0, #0
	bne _023042E0
	ldr r2, _02304578 ; =ov00_0231B3A4
	mov r0, r8
	mov r1, #1
	bl GpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_023042E0:
	add r0, sp, #0xab
	bl atoi
	str r0, [r5, #0x1a0]
	ldr r1, _02304588 ; =ov00_0231B274
	add r2, sp, #0x23
	mov r0, r6
	mov r3, #0x15
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streqb r0, [sp, #0x23]
	ldr r1, _0230458C ; =ov00_0231B3E8
	mov r0, r6
	add r2, r5, #0x610
	mov r3, #0x19
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streqb r0, [r5, #0x610]
	ldr r2, [r5, #0x1a4]
	cmp r2, #0
	beq _02304348
	ldr r1, _02304590 ; =ov00_0231B1F8
	add r0, sp, #0x18
	bl OS_SPrintf
	b _02304358
_02304348:
	ldr r0, _02304594 ; =ov00_0231B1FC
	add r1, sp, #0x18
	ldrb r0, [r0]
	strb r0, [r1]
_02304358:
	ldrsb r0, [r4, #0xc2]
	cmp r0, #0
	addne r0, r4, #0xc2
	bne _023043B0
	add r0, r5, #0x100
	ldrsb r0, [r0, #0x2f]
	add r2, sp, #0x18
	cmp r0, #0
	add r0, sp, #0x59
	beq _02304398
	add r3, r5, #0x2f
	ldr r1, _02304598 ; =ov00_0231B200
	add r3, r3, #0x100
	bl OS_SPrintf
	add r0, sp, #0x59
	b _023043B0
_02304398:
	ldr r1, _0230459C ; =ov00_0231B208
	add ip, r5, #0x144
	add r3, r5, #0x110
	str ip, [sp]
	bl OS_SPrintf
	add r0, sp, #0x59
_023043B0:
	stmia sp, {r0, r4}
	add r2, r4, #0x80
	str r2, [sp, #8]
	add r2, r4, #0xa1
	ldr r1, _023045A0 ; =ov00_0231B210
	ldr r3, _023045A4 ; =ov00_0231B220
	add r0, sp, #0xab
	str r2, [sp, #0xc]
	bl OS_SPrintf
	add r0, sp, #0xab
	bl strlen
	mov r1, r0
	add r0, sp, #0xab
	add r2, sp, #0x38
	bl MD5Digest
	ldr r1, _023045A8 ; =ov00_0231B3F0
	mov r0, r6
	add r2, sp, #0xab
	mov r3, #0x200
	bl GpiValueForKey
	cmp r0, #0
	bne _02304434
	ldr r2, _02304578 ; =ov00_0231B3A4
	mov r0, r8
	mov r1, #1
	bl GpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02304434:
	add r0, sp, #0x38
	add r1, sp, #0xab
	mov r2, #0x20
	bl memcmp
	cmp r0, #0
	beq _02304478
	ldr r2, _023045AC ; =ov00_0231B3F8
	mov r0, r8
	mov r1, #0x108
	bl GpiSetError
	mov r0, r8
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x2ac
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02304478:
	ldr r0, [r5, #0x100]
	cmp r0, #0
	beq _023044A0
	ldr r1, [r5, #0x1a0]
	mov r0, r8
	bl GpiProfileListAdd
	ldr r1, [r5, #0x1a0]
	str r1, [r0]
	ldr r1, [r5, #0x19c]
	str r1, [r0, #4]
_023044A0:
	mov r0, #3
	str r0, [r5, #0x1f4]
	ldr r1, [r7, #0xc]
	ldr r0, [r7, #0x10]
	str r1, [sp, #0x10]
	str r0, [sp, #0x14]
	cmp r1, #0
	beq _02304540
	mov r0, #0x20
	bl gsimalloc
	movs r4, r0
	bne _023044E8
	ldr r1, _023045B0 ; =ov00_0231B1E8
	mov r0, r8
	bl gpiSetErrorString
	add sp, sp, #0x2ac
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_023044E8:
	mov r1, #0
	mov r2, #0x20
	bl memset
	ldr r0, [r5, #0x1a0]
	mov r3, #0
	str r0, [r4, #4]
	add r1, sp, #0x23
	add r0, r4, #8
	mov r2, #0x15
	str r3, [r4]
	bl strzcpy_gsi
	add r1, sp, #0x10
	mov r0, r8
	mov r3, r4
	str r7, [sp]
	mov r2, #0
	str r2, [sp, #4]
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x2ac
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02304540:
	mov r0, r8
	mov r1, r7
	bl GpiRemoveOperation
_0230454C:
	mov r0, #0
	add sp, sp, #0x2ac
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02304558: .word 0x00000106
_0230455C: .word 0x00000201
_02304560: .word ov00_0231B35C
_02304564: .word ov00_0231B364
_02304568: .word ov00_0231B36C
_0230456C: .word ov00_0231B25C
_02304570: .word ov00_0231B39C
_02304574: .word ov00_0231B290
_02304578: .word ov00_0231B3A4
_0230457C: .word ov00_0231B29C
_02304580: .word ov00_0231B3D4
_02304584: .word ov00_0231B3DC
_02304588: .word ov00_0231B274
_0230458C: .word ov00_0231B3E8
_02304590: .word ov00_0231B1F8
_02304594: .word ov00_0231B1FC
_02304598: .word ov00_0231B200
_0230459C: .word ov00_0231B208
_023045A0: .word ov00_0231B210
_023045A4: .word ov00_0231B220
_023045A8: .word ov00_0231B3F0
_023045AC: .word ov00_0231B3F8
_023045B0: .word ov00_0231B1E8
	arm_func_end GpiProcessConnect

	arm_func_start GpiCheckConnect
GpiCheckConnect: ; 0x023045B4
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r4, [r5]
	add r2, sp, #0
	ldr r1, [r4, #0x1f0]
	bl GpiCheckSocketConnect
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r0, [sp]
	cmp r0, #4
	bne _02304608
	ldr r1, _02304620 ; =0x00000107
	ldr r2, _02304624 ; =ov00_0231B418
	mov r0, r5
	bl GpiSetError
	mov r0, r5
	mov r1, #4
	mov r2, #1
	bl GpiCallErrorCallback
	mov r0, #4
	ldmia sp!, {r3, r4, r5, pc}
_02304608:
	cmp r0, #0
	moveq r0, #0
	movne r0, #2
	strne r0, [r4, #0x1f4]
	movne r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02304620: .word 0x00000107
_02304624: .word ov00_0231B418
	arm_func_end GpiCheckConnect

	arm_func_start GpiDisconnectCleanupProfile
GpiDisconnectCleanupProfile: ; 0x02304628
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r1
	ldr r1, [r5, #8]
	mov r6, r0
	cmp r1, #0
	ldr r4, [r6]
	beq _0230468C
	ldr r0, [r4, #0x104]
	cmp r0, #0
	bne _0230468C
	ldr r0, [r1, #8]
	bl gsifree
	ldr r0, [r5, #8]
	mov r1, #0
	str r1, [r0, #8]
	ldr r0, [r5, #8]
	ldr r0, [r0, #0xc]
	bl gsifree
	ldr r0, [r5, #8]
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r0, [r5, #8]
	bl gsifree
	mov r0, #0
	str r0, [r5, #8]
_0230468C:
	ldr r1, [r5, #0xc]
	cmp r1, #0
	beq _02304730
	ldr r0, [r4, #0x104]
	cmp r0, #0
	bne _02304730
	ldr r0, [r1, #8]
	bl gsifree
	ldr r0, [r5, #0xc]
	mov r1, #0
	str r1, [r0, #8]
	ldr r0, [r5, #0xc]
	ldr r0, [r0, #0xc]
	bl gsifree
	ldr r0, [r5, #0xc]
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r0, [r5, #0xc]
	ldr r0, [r0, #0x10]
	bl gsifree
	ldr r0, [r5, #0xc]
	mov r1, #0
	str r1, [r0, #0x10]
	ldr r0, [r5, #0xc]
	ldr r0, [r0, #0x14]
	bl gsifree
	ldr r0, [r5, #0xc]
	mov r1, #0
	str r1, [r0, #0x14]
	ldr r0, [r5, #0xc]
	ldr r0, [r0, #0x38]
	cmp r0, #0
	beq _02304720
	bl ArrayFree_Gsi
	ldr r0, [r5, #0xc]
	mov r1, #0
	str r1, [r0, #0x38]
_02304720:
	ldr r0, [r5, #0xc]
	bl gsifree
	mov r0, #0
	str r0, [r5, #0xc]
_02304730:
	ldr r0, [r5, #0x14]
	bl gsifree
	mov r0, #0
	str r0, [r5, #0x14]
	ldr r0, [r5, #0x1c]
	bl gsifree
	mov r0, #0
	str r0, [r5, #0x1c]
	str r0, [r5, #0x18]
	ldr r0, [r5, #0x10]
	cmp r0, #0
	beq _0230477C
	ldr r0, [r4, #0x104]
	cmp r0, #1
	ldreq r0, [r5, #8]
	cmpeq r0, #0
	ldreq r0, [r5, #0xc]
	cmpeq r0, #0
	bne _02304790
_0230477C:
	mov r0, r6
	mov r1, r5
	bl GpiRemoveProfile
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_02304790:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end GpiDisconnectCleanupProfile

	arm_func_start GpiDisconnect
GpiDisconnect: ; 0x02304798
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0xc
	mov r5, r0
	ldr r4, [r5]
	ldr r2, [r4, #0x1f4]
	cmp r2, #4
	addeq sp, sp, #0xc
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	cmp r2, #0
	beq _0230485C
	cmp r1, #0
	beq _023047FC
	cmp r2, #3
	bne _023047FC
	ldr r2, _02304928 ; =ov00_0231B440
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r5
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _0230492C ; =ov00_0231B31C
	mov r0, r5
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
_023047FC:
	mov r1, #1
	ldr r0, _02304930 ; =ov00_0231B454
	str r1, [sp]
	str r0, [sp, #4]
	ldr r1, [r4, #0x1f0]
	add r3, sp, #8
	mov r0, r5
	add r2, r4, #0x210
	bl GpiSendFromBuffer
	ldr r0, [r4, #0x1f0]
	mvn r1, #0
	cmp r0, r1
	beq _02304848
	mov r1, #2
	bl shutdown
	ldr r0, [r4, #0x1f0]
	bl SocketClose
	mvn r0, #0
	str r0, [r4, #0x1f0]
_02304848:
	mov r0, #4
	str r0, [r4, #0x1f4]
	mov r0, #0
	str r0, [r4, #0x19c]
	str r0, [r4, #0x1a0]
_0230485C:
	ldr r0, [r4, #0x1f8]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x1f8]
	ldr r0, [r4, #0x208]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x208]
	ldr r0, [r4, #0x210]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x210]
	ldr r0, [r4, #0x5e0]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x5e0]
	ldr r0, [r4, #0x5f0]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x5f0]
	ldr r1, [r4, #0x5c4]
	cmp r1, #0
	beq _023048CC
_023048B8:
	mov r0, r5
	bl GpiRemoveOperation
	ldr r1, [r4, #0x5c4]
	cmp r1, #0
	bne _023048B8
_023048CC:
	mov r0, #0
	str r0, [r4, #0x5c4]
	ldr r6, [r4, #0x5d4]
	cmp r6, #0
	beq _023048F8
_023048E0:
	mov r1, r6
	ldr r6, [r6, #0x4c]
	mov r0, r5
	bl GpiDestroyPeer
	cmp r6, #0
	bne _023048E0
_023048F8:
	mov r0, #0
	str r0, [r4, #0x5d4]
	ldr r6, _02304934 ; =GpiDisconnectCleanupProfile
	mov r4, r0
_02304908:
	mov r0, r5
	mov r1, r6
	mov r2, r4
	bl GpiProfileMap
	cmp r0, #0
	beq _02304908
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_02304928: .word ov00_0231B440
_0230492C: .word ov00_0231B31C
_02304930: .word ov00_0231B454
_02304934: .word GpiDisconnectCleanupProfile
	arm_func_end GpiDisconnect

	arm_func_start gpiIsValidDate
gpiIsValidDate: ; 0x02304938
	stmdb sp!, {r3, r4, r5, lr}
	cmp r0, #0
	cmpeq r1, #0
	cmpeq r2, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r0, #0
	cmpge r1, #0
	cmpge r2, #0
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, pc}
	cmp r1, #0xc
	addls pc, pc, r1, lsl #2
	b _02304A40
_02304970: ; jump table
	b _023049A4 ; case 0
	b _023049B4 ; case 1
	b _023049D4 ; case 2
	b _023049B4 ; case 3
	b _023049C4 ; case 4
	b _023049B4 ; case 5
	b _023049C4 ; case 6
	b _023049B4 ; case 7
	b _023049B4 ; case 8
	b _023049C4 ; case 9
	b _023049B4 ; case 10
	b _023049C4 ; case 11
	b _023049B4 ; case 12
_023049A4:
	cmp r0, #0
	beq _02304A48
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_023049B4:
	cmp r0, #0x1f
	ble _02304A48
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_023049C4:
	cmp r0, #0x1e
	ble _02304A48
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_023049D4:
	mov r4, r2, lsr #0x1f
	rsb r3, r4, r2, lsl #30
	adds r3, r4, r3, ror #30
	bne _02304A00
	ldr ip, _02304A90 ; =0x51EB851F
	mov lr, #0x64
	smull r3, r5, ip, r2
	add r5, r4, r5, asr #5
	smull r3, ip, lr, r5
	subs r5, r2, r3
	bne _02304A20
_02304A00:
	ldr lr, _02304A90 ; =0x51EB851F
	mov r3, r2, lsr #0x1f
	smull ip, r4, lr, r2
	add r4, r3, r4, asr #7
	mov lr, #0x190
	smull r3, ip, lr, r4
	subs r4, r2, r3
	bne _02304A30
_02304A20:
	cmp r0, #0x1d
	ble _02304A48
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_02304A30:
	cmp r0, #0x1c
	ble _02304A48
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_02304A40:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_02304A48:
	ldr ip, _02304A94 ; =0x0000076C
	cmp r2, ip
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, pc}
	add r3, ip, #0xb3
	cmp r2, r3
	movgt r0, #0
	ldmgtia sp!, {r3, r4, r5, pc}
	bne _02304A88
	cmp r1, #6
	movgt r0, #0
	ldmgtia sp!, {r3, r4, r5, pc}
	bne _02304A88
	cmp r0, #6
	movgt r0, #0
	ldmgtia sp!, {r3, r4, r5, pc}
_02304A88:
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02304A90: .word 0x51EB851F
_02304A94: .word 0x0000076C
	arm_func_end gpiIsValidDate

	arm_func_start GpiDateToInt
GpiDateToInt: ; 0x02304A98
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov lr, r1, asr #0x18
	mov ip, r1, asr #0x10
	mov r1, r1, lsl #0x10
	and r5, ip, #0xff
	and r4, lr, #0xff
	mov sb, r0
	mov r6, r1, lsr #0x10
	mov r8, r2
	mov r0, r4
	mov r1, r5
	mov r2, r6
	mov r7, r3
	bl gpiIsValidDate
	cmp r0, #0
	bne _02304AEC
	ldr r1, _02304B04 ; =ov00_0231B458
	mov r0, sb
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_02304AEC:
	str r4, [r8]
	ldr r0, [sp, #0x20]
	str r5, [r7]
	str r6, [r0]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_02304B04: .word ov00_0231B458
	arm_func_end GpiDateToInt

	arm_func_start gpiInfoCacheToArg
gpiInfoCacheToArg: ; 0x02304B08
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	ldr r1, [r5]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r4, #8]
	beq _02304B34
	add r0, r4, #8
	mov r2, #0x1f
	bl strzcpy_gsi
_02304B34:
	ldr r1, [r5, #4]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r4, #0x27]
	beq _02304B54
	add r0, r4, #0x27
	mov r2, #0x15
	bl strzcpy_gsi
_02304B54:
	ldr r1, [r5, #8]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r4, #0x3c]
	beq _02304B74
	add r0, r4, #0x3c
	mov r2, #0x33
	bl strzcpy_gsi
_02304B74:
	ldr r1, [r5, #0xc]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r4, #0x6f]
	beq _02304B94
	add r0, r4, #0x6f
	mov r2, #0x1f
	bl strzcpy_gsi
_02304B94:
	ldr r1, [r5, #0x10]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r4, #0x8e]
	beq _02304BB4
	add r0, r4, #0x8e
	mov r2, #0x1f
	bl strzcpy_gsi
_02304BB4:
	ldr r1, [r5, #0x14]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r4, #0xad]
	beq _02304BD4
	add r0, r4, #0xad
	mov r2, #0x4c
	bl strzcpy_gsi
_02304BD4:
	ldr r3, [r5, #0x18]
	add r0, r4, #0x100
	add r1, r5, #0x1c
	mov r2, #0xb
	str r3, [r4, #0xfc]
	bl strzcpy_gsi
	add r0, r4, #0xb
	add r0, r0, #0x100
	add r1, r5, #0x27
	mov r2, #3
	bl strzcpy_gsi
	ldr r0, [r5, #0x2c]
	adds r1, r5, #0x34
	str r0, [r4, #0x110]
	ldr r0, [r5, #0x30]
	str r0, [r4, #0x114]
	moveq r0, #0
	streqb r0, [r4, #0x118]
	beq _02304C2C
	add r0, r4, #0x118
	mov r2, #0x80
	bl strzcpy_gsi
_02304C2C:
	ldr r0, [r5, #0xb4]
	str r0, [r4, #0x198]
	ldr r0, [r5, #0xb8]
	str r0, [r4, #0x19c]
	ldr r0, [r5, #0xbc]
	str r0, [r4, #0x1a0]
	ldr r0, [r5, #0xc0]
	str r0, [r4, #0x1a4]
	ldr r0, [r5, #0xc4]
	str r0, [r4, #0x1a8]
	ldr r1, [r5, #0xc8]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r4, #0x1ac]
	beq _02304C74
	add r0, r4, #0x1ac
	mov r2, #0x33
	bl strzcpy_gsi
_02304C74:
	ldr r0, [r5, #0x18]
	str r0, [r4, #0xfc]
	ldr r0, [r5, #0x2c]
	str r0, [r4, #0x110]
	ldr r0, [r5, #0x30]
	str r0, [r4, #0x114]
	ldr r0, [r5, #0xb4]
	str r0, [r4, #0x198]
	ldr r0, [r5, #0xb8]
	str r0, [r4, #0x19c]
	ldr r0, [r5, #0xbc]
	str r0, [r4, #0x1a0]
	ldr r0, [r5, #0xc0]
	str r0, [r4, #0x1a4]
	ldr r0, [r5, #0xc4]
	str r0, [r4, #0x1a8]
	ldr r0, [r5, #0xcc]
	str r0, [r4, #0x1e0]
	ldr r0, [r5, #0xd0]
	str r0, [r4, #0x1e4]
	ldr r0, [r5, #0xd4]
	str r0, [r4, #0x1e8]
	ldr r0, [r5, #0xd8]
	str r0, [r4, #0x1ec]
	ldr r0, [r5, #0xdc]
	str r0, [r4, #0x1f0]
	ldr r0, [r5, #0xe0]
	str r0, [r4, #0x1f4]
	ldr r0, [r5, #0xe4]
	str r0, [r4, #0x1f8]
	ldr r0, [r5, #0xe8]
	str r0, [r4, #0x1fc]
	ldr r0, [r5, #0xec]
	str r0, [r4, #0x200]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gpiInfoCacheToArg

	arm_func_start GpiProcessGetInfo
GpiProcessGetInfo: ; 0x02304D00
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x268
	mov r4, r2
	mov sl, r0
	mov fp, r1
	mov r1, r4
	mov r2, #1
	ldr r6, [sl]
	bl GpiCheckForError
	cmp r0, #0
	addne sp, sp, #0x268
	movne r0, #4
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230546C ; =ov00_0231B468
	mov r0, r4
	mov r2, #4
	bl strncmp
	cmp r0, #0
	beq _02304D78
	ldr r2, _02305470 ; =ov00_0231B470
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x268
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02304D78:
	ldr r1, _02305474 ; =ov00_0231B4A0
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	bne _02304DC0
	ldr r2, _02305470 ; =ov00_0231B470
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x268
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02304DC0:
	add r0, sp, #0xec
	bl atoi
	mov sb, r0
	add r2, sp, #0x10
	mov r0, sl
	mov r1, sb
	bl GpiGetProfile
	mov r0, #0
	add r7, sp, #0x178
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov r5, #7
_02304DF4:
	stmia r7!, {r0, r1, r2, r3}
	stmia r7!, {r0, r1, r2, r3}
	subs r5, r5, #1
	bne _02304DF4
	stmia r7!, {r0, r1, r2, r3}
	add r3, sp, #0xb8
	add r1, sp, #0x66
	add r2, sp, #0xcd
	add r5, sp, #0x85
	add r0, sp, #0x47
	str r3, [sp, #0x17c]
	add r3, sp, #0x12c
	str r1, [sp, #0x184]
	str r5, [sp, #0x180]
	add r5, sp, #0x14
	str r0, [sp, #0x188]
	str r3, [sp, #0x18c]
	ldr r1, _02305478 ; =ov00_0231B4AC
	mov r0, r4
	mov r3, #0x1f
	str r2, [sp, #0x178]
	str r5, [sp, #0x240]
	bl GpiValueForKey
	cmp r0, #0
	ldreq r0, [sp, #0x178]
	moveq r1, #0
	streqb r1, [r0]
	ldr r2, [sp, #0x17c]
	ldr r1, _0230547C ; =ov00_0231B4B4
	mov r0, r4
	mov r3, #0x15
	bl GpiValueForKey
	cmp r0, #0
	ldreq r0, [sp, #0x17c]
	moveq r1, #0
	streqb r1, [r0]
	ldr r2, [sp, #0x180]
	ldr r1, _02305480 ; =ov00_0231B4C4
	mov r0, r4
	mov r3, #0x33
	bl GpiValueForKey
	cmp r0, #0
	ldreq r0, [sp, #0x180]
	moveq r1, #0
	streqb r1, [r0]
	ldr r2, [sp, #0x184]
	ldr r1, _02305484 ; =ov00_0231B4CC
	mov r0, r4
	mov r3, #0x1f
	bl GpiValueForKey
	cmp r0, #0
	ldreq r0, [sp, #0x184]
	moveq r1, #0
	streqb r1, [r0]
	ldr r2, [sp, #0x188]
	ldr r1, _02305488 ; =ov00_0231B4D8
	mov r0, r4
	mov r3, #0x1f
	bl GpiValueForKey
	cmp r0, #0
	ldreq r0, [sp, #0x188]
	moveq r1, #0
	streqb r1, [r0]
	ldr r1, _0230548C ; =ov00_0231B4E4
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	mvneq r0, #0
	streq r0, [sp, #0x190]
	beq _02304F20
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x190]
_02304F20:
	ldr r2, [sp, #0x18c]
	ldr r1, _02305490 ; =ov00_0231B4F0
	mov r0, r4
	mov r3, #0x4c
	bl GpiValueForKey
	cmp r0, #0
	ldreq r0, [sp, #0x18c]
	moveq r1, #0
	streqb r1, [r0]
	ldr r1, _02305494 ; =ov00_0231B4FC
	add r2, sp, #0x194
	mov r0, r4
	mov r3, #0xb
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	add r2, sp, #0x100
	streqb r0, [sp, #0x194]
	ldr r1, _02305498 ; =ov00_0231B508
	add r2, r2, #0x9f
	mov r0, r4
	mov r3, #3
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streqb r0, [sp, #0x19f]
	ldr r1, _0230549C ; =ov00_0231B518
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x1a4]
	beq _02304FBC
	add r0, sp, #0xec
	bl atof
	bl _d2f
	str r0, [sp, #0x1a4]
_02304FBC:
	ldr r1, _023054A0 ; =ov00_0231B520
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x1a8]
	beq _02304FF0
	add r0, sp, #0xec
	bl atof
	bl _d2f
	str r0, [sp, #0x1a8]
_02304FF0:
	ldr r1, _023054A4 ; =ov00_0231B528
	add r2, sp, #0x1ac
	mov r0, r4
	mov r3, #0x80
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streqb r0, [sp, #0x1ac]
	ldr r1, _023054A8 ; =ov00_0231B530
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	bne _02305040
	mov r0, #0
	str r0, [sp, #0x22c]
	str r0, [sp, #0x230]
	str r0, [sp, #0x234]
	b _02305070
_02305040:
	add r0, sp, #0xec
	bl atoi
	add r5, sp, #0x234
	mov r1, r0
	add r2, sp, #0x22c
	add r3, sp, #0x230
	mov r0, sl
	str r5, [sp]
	bl GpiDateToInt
	cmp r0, #0
	addne sp, sp, #0x268
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02305070:
	ldr r1, _023054AC ; =ov00_0231B53C
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	ldreq r0, _023054B0 ; =0x00000502
	streq r0, [sp, #0x238]
	beq _023050BC
	ldrsb r0, [sp, #0xec]
	cmp r0, #0x30
	moveq r0, #0x500
	streq r0, [sp, #0x238]
	beq _023050BC
	cmp r0, #0x31
	ldreq r0, _023054B4 ; =0x00000501
	streq r0, [sp, #0x238]
	ldrne r0, _023054B0 ; =0x00000502
	strne r0, [sp, #0x238]
_023050BC:
	ldr r1, _023054B8 ; =ov00_0231B544
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	mvneq r0, #0
	streq r0, [sp, #0x23c]
	beq _023050EC
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x23c]
_023050EC:
	ldr r2, [sp, #0x240]
	ldr r1, _023054BC ; =ov00_0231B54C
	mov r0, r4
	mov r3, #0x33
	bl GpiValueForKey
	cmp r0, #0
	ldreq r0, [sp, #0x240]
	moveq r1, #0
	streqb r1, [r0]
	ldr r1, _023054C0 ; =ov00_0231B554
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x244]
	beq _02305140
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x244]
_02305140:
	ldr r1, _023054C4 ; =ov00_0231B55C
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x248]
	beq _02305170
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x248]
_02305170:
	ldr r1, _023054C8 ; =ov00_0231B564
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x24c]
	beq _023051A0
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x24c]
_023051A0:
	ldr r1, _023054CC ; =ov00_0231B56C
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x250]
	beq _023051D0
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x250]
_023051D0:
	ldr r1, _023054D0 ; =ov00_0231B574
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x254]
	beq _02305200
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x254]
_02305200:
	ldr r1, _023054D4 ; =ov00_0231B57C
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x258]
	beq _02305230
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x258]
_02305230:
	ldr r1, _023054D8 ; =ov00_0231B584
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x25c]
	beq _02305260
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x25c]
_02305260:
	ldr r1, _023054DC ; =ov00_0231B58C
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x260]
	beq _02305290
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x260]
_02305290:
	ldr r1, _023054E0 ; =ov00_0231B594
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streq r0, [sp, #0x264]
	beq _023052C0
	add r0, sp, #0xec
	bl atoi
	str r0, [sp, #0x264]
_023052C0:
	ldr r1, _023054E4 ; =ov00_0231B59C
	add r2, sp, #0xec
	mov r0, r4
	mov r3, #0x40
	bl GpiValueForKey
	cmp r0, #0
	bne _02305308
	ldr r2, _02305470 ; =ov00_0231B470
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x268
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02305308:
	ldr r7, [r6, #0x5d4]
	ldr r8, [r6, #0x100]
	cmp r7, #0
	beq _02305364
	mov r5, #0x66
	mov r4, #1
_02305320:
	ldr r0, [r7, #0x10]
	cmp r0, sb
	ldreq r0, [r7]
	cmpeq r0, #0x65
	bne _02305358
	ldr r0, [sp, #0x10]
	cmp r0, #0
	bne _02305350
	mov r0, sl
	mov r1, sb
	bl GpiProfileListAdd
	str r0, [sp, #0x10]
_02305350:
	mov r8, r4
	str r5, [r7]
_02305358:
	ldr r7, [r7, #0x4c]
	cmp r7, #0
	bne _02305320
_02305364:
	ldr r0, [sp, #0x10]
	cmp r0, #0
	bne _0230538C
	ldr r0, [r6, #0x100]
	cmp r0, #0
	beq _0230538C
	mov r0, sl
	mov r1, sb
	bl GpiProfileListAdd
	str r0, [sp, #0x10]
_0230538C:
	cmp r8, #0
	beq _023053BC
	ldr r0, [sp, #0x10]
	ldr r0, [r0, #0x1c]
	bl gsifree
	ldr r1, [sp, #0x10]
	mov r2, #0
	add r0, sp, #0xec
	str r2, [r1, #0x1c]
	bl goastrdup
	ldr r1, [sp, #0x10]
	str r0, [r1, #0x1c]
_023053BC:
	ldr r0, [r6, #0x100]
	cmp r0, #0
	beq _023053D8
	ldr r1, [sp, #0x10]
	add r2, sp, #0x178
	mov r0, sl
	bl GpiSetInfoCache
_023053D8:
	ldr r1, [fp, #0xc]
	ldr r0, [fp, #0x10]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	cmp r1, #0
	beq _02305454
	mov r0, #0x204
	bl gsimalloc
	movs r4, r0
	bne _02305418
	ldr r1, _023054E8 ; =ov00_0231B5A4
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0x268
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02305418:
	add r0, sp, #0x178
	mov r1, r4
	bl gpiInfoCacheToArg
	mov r2, #0
	stmia r4, {r2, sb}
	str fp, [sp]
	add r1, sp, #8
	str r2, [sp, #4]
	mov r0, sl
	mov r3, r4
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x268
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02305454:
	mov r0, sl
	mov r1, fp
	bl GpiRemoveOperation
	mov r0, #0
	add sp, sp, #0x268
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0230546C: .word ov00_0231B468
_02305470: .word ov00_0231B470
_02305474: .word ov00_0231B4A0
_02305478: .word ov00_0231B4AC
_0230547C: .word ov00_0231B4B4
_02305480: .word ov00_0231B4C4
_02305484: .word ov00_0231B4CC
_02305488: .word ov00_0231B4D8
_0230548C: .word ov00_0231B4E4
_02305490: .word ov00_0231B4F0
_02305494: .word ov00_0231B4FC
_02305498: .word ov00_0231B508
_0230549C: .word ov00_0231B518
_023054A0: .word ov00_0231B520
_023054A4: .word ov00_0231B528
_023054A8: .word ov00_0231B530
_023054AC: .word ov00_0231B53C
_023054B0: .word 0x00000502
_023054B4: .word 0x00000501
_023054B8: .word ov00_0231B544
_023054BC: .word ov00_0231B54C
_023054C0: .word ov00_0231B554
_023054C4: .word ov00_0231B55C
_023054C8: .word ov00_0231B564
_023054CC: .word ov00_0231B56C
_023054D0: .word ov00_0231B574
_023054D4: .word ov00_0231B57C
_023054D8: .word ov00_0231B584
_023054DC: .word ov00_0231B58C
_023054E0: .word ov00_0231B594
_023054E4: .word ov00_0231B59C
_023054E8: .word ov00_0231B5A4
	arm_func_end GpiProcessGetInfo

	arm_func_start GpiAddLocalInfo
GpiAddLocalInfo: ; 0x023054EC
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r4, [r6]
	mov r5, r1
	ldr r2, [r4, #0x5e8]
	cmp r2, #0
	ble _02305568
	ldr r2, _023055C4 ; =ov00_0231B5B4
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r6
	mov r1, r5
	bl gpiAppendIntToBuffer
	ldr r2, [r4, #0x5e0]
	mov r0, r6
	mov r1, r5
	bl gpiAppendStringToBuffer
	ldr r2, _023055C8 ; =ov00_0231B5CC
	mov r0, r6
	mov r1, r5
	bl gpiAppendStringToBuffer
	mov r0, r6
	mov r1, r5
	ldr r2, [r4, #0x1a4]
	bl gpiAppendIntToBuffer
	mov r0, r6
	mov r1, r5
	ldr r2, _023055CC ; =ov00_0231B5D8
	bl gpiAppendStringToBuffer
	mov r0, #0
	str r0, [r4, #0x5e8]
_02305568:
	ldr r0, [r4, #0x5f8]
	cmp r0, #0
	ble _023055BC
	ldr r2, _023055D0 ; =ov00_0231B5E0
	mov r0, r6
	mov r1, r5
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r6
	mov r1, r5
	bl gpiAppendIntToBuffer
	ldr r2, [r4, #0x5f0]
	mov r0, r6
	mov r1, r5
	bl gpiAppendStringToBuffer
	ldr r2, _023055CC ; =ov00_0231B5D8
	mov r0, r6
	mov r1, r5
	bl gpiAppendStringToBuffer
	mov r0, #0
	str r0, [r4, #0x5f8]
_023055BC:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_023055C4: .word ov00_0231B5B4
_023055C8: .word ov00_0231B5CC
_023055CC: .word ov00_0231B5D8
_023055D0: .word ov00_0231B5E0
	arm_func_end GpiAddLocalInfo

	arm_func_start GpiSendLocalInfo
GpiSendLocalInfo: ; 0x023055D4
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r4, [r6]
	mov r5, r2
	mov r2, r1
	add r1, r4, #0x5e0
	bl gpiAppendStringToBuffer
	cmp r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, r6
	mov r2, r5
	add r1, r4, #0x5e0
	bl gpiAppendStringToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end GpiSendLocalInfo

	arm_func_start GpiSendUserInfo
GpiSendUserInfo: ; 0x02305614
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r4, [r6]
	mov r5, r2
	mov r2, r1
	add r1, r4, #0x5f0
	bl gpiAppendStringToBuffer
	cmp r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, r6
	mov r2, r5
	add r1, r4, #0x5f0
	bl gpiAppendStringToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end GpiSendUserInfo

	arm_func_start gpiSetInfoi
gpiSetInfoi: ; 0x02305654
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	sub r1, r1, #6
	sub r1, r1, #0x700
	mov r4, r0
	cmp r1, #0x18
	addls pc, pc, r1, lsl #2
	b _02305A98
_02305674: ; jump table
	b _023057AC ; case 0
	b _02305A98 ; case 1
	b _023056D8 ; case 2
	b _02305A98 ; case 3
	b _02305A98 ; case 4
	b _02305720 ; case 5
	b _023057D8 ; case 6
	b _02305804 ; case 7
	b _02305830 ; case 8
	b _02305A98 ; case 9
	b _02305868 ; case 10
	b _02305A98 ; case 11
	b _023058A0 ; case 12
	b _023058D8 ; case 13
	b _02305904 ; case 14
	b _02305930 ; case 15
	b _02305A98 ; case 16
	b _02305A98 ; case 17
	b _02305964 ; case 18
	b _02305990 ; case 19
	b _023059BC ; case 20
	b _023059E8 ; case 21
	b _02305A14 ; case 22
	b _02305A40 ; case 23
	b _02305A6C ; case 24
_023056D8:
	cmp r2, #0
	bge _023056F4
	ldr r1, _02305ABC ; =ov00_0231B5F4
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #2
	ldmia sp!, {r4, pc}
_023056F4:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305AC4 ; =ov00_0231B4FC
	add r2, sp, #0
	mov r0, r4
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305720:
	cmp r2, #0x500
	beq _02305744
	ldr r1, _02305AC8 ; =0x00000501
	cmp r2, r1
	beq _02305760
	add r1, r1, #1
	cmp r2, r1
	beq _0230577C
	b _02305798
_02305744:
	ldr r1, _02305ACC ; =ov00_0231B53C
	ldr r2, _02305AD0 ; =ov00_0231B60C
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305760:
	ldr r1, _02305ACC ; =ov00_0231B53C
	ldr r2, _02305AD4 ; =ov00_0231B610
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_0230577C:
	ldr r1, _02305ACC ; =ov00_0231B53C
	ldr r2, _02305AD8 ; =ov00_0231B614
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305798:
	ldr r1, _02305ADC ; =ov00_0231B618
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #2
	ldmia sp!, {r4, pc}
_023057AC:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305AE0 ; =ov00_0231B4E4
	add r2, sp, #0
	mov r0, r4
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_023057D8:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305AE4 ; =ov00_0231B628
	add r2, sp, #0
	mov r0, r4
	bl GpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305804:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305AE8 ; =ov00_0231B638
	add r2, sp, #0
	mov r0, r4
	bl GpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305830:
	mov r0, r2, asr #3
	add r2, r2, r0, lsr #28
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	mov r2, r2, asr #4
	bl OS_SPrintf
	ldr r1, _02305AEC ; =ov00_0231B644
	add r2, sp, #0
	mov r0, r4
	bl GpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305868:
	mov r0, r2, asr #1
	add r2, r2, r0, lsr #30
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	mov r2, r2, asr #2
	bl OS_SPrintf
	ldr r1, _02305AF0 ; =ov00_0231B650
	add r2, sp, #0
	mov r0, r4
	bl GpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_023058A0:
	mov r0, r2, asr #1
	add r2, r2, r0, lsr #30
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	mov r2, r2, asr #2
	bl OS_SPrintf
	ldr r1, _02305AF4 ; =ov00_0231B660
	add r2, sp, #0
	mov r0, r4
	bl GpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_023058D8:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305AF8 ; =ov00_0231B670
	add r2, sp, #0
	mov r0, r4
	bl GpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305904:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305AFC ; =ov00_0231B680
	add r2, sp, #0
	mov r0, r4
	bl GpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305930:
	ldr r1, _02305AC0 ; =ov00_0231B608
	cmp r2, #0
	movne r2, #1
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B00 ; =ov00_0231B694
	add r2, sp, #0
	mov r0, r4
	bl GpiSendUserInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305964:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B04 ; =ov00_0231B554
	add r2, sp, #0
	mov r0, r4
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305990:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B08 ; =ov00_0231B55C
	add r2, sp, #0
	mov r0, r4
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_023059BC:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B0C ; =ov00_0231B564
	add r2, sp, #0
	mov r0, r4
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_023059E8:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B10 ; =ov00_0231B56C
	add r2, sp, #0
	mov r0, r4
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305A14:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B14 ; =ov00_0231B574
	add r2, sp, #0
	mov r0, r4
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305A40:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B18 ; =ov00_0231B57C
	add r2, sp, #0
	mov r0, r4
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305A6C:
	ldr r1, _02305AC0 ; =ov00_0231B608
	add r0, sp, #0
	bl OS_SPrintf
	ldr r1, _02305B1C ; =ov00_0231B584
	add r2, sp, #0
	mov r0, r4
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02305AB0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
_02305A98:
	ldr r1, _02305B20 ; =ov00_0231B6A4
	mov r0, r4
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #2
	ldmia sp!, {r4, pc}
_02305AB0:
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_02305ABC: .word ov00_0231B5F4
_02305AC0: .word ov00_0231B608
_02305AC4: .word ov00_0231B4FC
_02305AC8: .word 0x00000501
_02305ACC: .word ov00_0231B53C
_02305AD0: .word ov00_0231B60C
_02305AD4: .word ov00_0231B610
_02305AD8: .word ov00_0231B614
_02305ADC: .word ov00_0231B618
_02305AE0: .word ov00_0231B4E4
_02305AE4: .word ov00_0231B628
_02305AE8: .word ov00_0231B638
_02305AEC: .word ov00_0231B644
_02305AF0: .word ov00_0231B650
_02305AF4: .word ov00_0231B660
_02305AF8: .word ov00_0231B670
_02305AFC: .word ov00_0231B680
_02305B00: .word ov00_0231B694
_02305B04: .word ov00_0231B554
_02305B08: .word ov00_0231B55C
_02305B0C: .word ov00_0231B564
_02305B10: .word ov00_0231B56C
_02305B14: .word ov00_0231B574
_02305B18: .word ov00_0231B57C
_02305B1C: .word ov00_0231B584
_02305B20: .word ov00_0231B6A4
	arm_func_end gpiSetInfoi

	arm_func_start GpiSetInfos
GpiSetInfos: ; 0x02305B24
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x130
	mov r6, r0
	movs r5, r2
	ldr r4, [r6]
	bne _02305B50
	ldr r1, _02306284 ; =ov00_0231B6B4
	bl gpiSetErrorString
	add sp, sp, #0x130
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_02305B50:
	sub r1, r1, #0x700
	cmp r1, #0x1e
	addls pc, pc, r1, lsl #2
	b _02306260
_02305B60: ; jump table
	b _02305BDC ; case 0
	b _02305C3C ; case 1
	b _02305CA0 ; case 2
	b _02305D08 ; case 3
	b _02305D7C ; case 4
	b _02305DAC ; case 5
	b _02305F30 ; case 6
	b _02305DDC ; case 7
	b _02305E0C ; case 8
	b _02305E3C ; case 9
	b _02306260 ; case 10
	b _02305E94 ; case 11
	b _02306260 ; case 12
	b _02305F60 ; case 13
	b _02305F88 ; case 14
	b _02305FB0 ; case 15
	b _02305FE0 ; case 16
	b _02306008 ; case 17
	b _02306038 ; case 18
	b _02306260 ; case 19
	b _02306060 ; case 20
	b _02306088 ; case 21
	b _023060B0 ; case 22
	b _023060E0 ; case 23
	b _02306110 ; case 24
	b _02306140 ; case 25
	b _02306170 ; case 26
	b _023061A0 ; case 27
	b _023061D0 ; case 28
	b _02306200 ; case 29
	b _02306230 ; case 30
_02305BDC:
	ldrsb r1, [r5]
	cmp r1, #0
	bne _02305BFC
	ldr r1, _02306284 ; =ov00_0231B6B4
	bl gpiSetErrorString
	add sp, sp, #0x130
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_02305BFC:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy_gsi
	add r1, sp, #0x2d
	add r0, r4, #0x110
	mov r2, #0x1f
	bl strzcpy_gsi
	ldr r1, _02306288 ; =ov00_0231B4AC
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305C3C:
	ldrsb r1, [r5]
	cmp r1, #0
	bne _02305C5C
	ldr r1, _02306284 ; =ov00_0231B6B4
	bl gpiSetErrorString
	add sp, sp, #0x130
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_02305C5C:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x15
	bl strzcpy_gsi
	add r0, r4, #0x2f
	add r1, sp, #0x2d
	add r0, r0, #0x100
	mov r2, #0x15
	bl strzcpy_gsi
	ldr r1, _0230628C ; =ov00_0231B4B4
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305CA0:
	ldrsb r1, [r5]
	cmp r1, #0
	bne _02305CC0
	ldr r1, _02306284 ; =ov00_0231B6B4
	bl gpiSetErrorString
	add sp, sp, #0x130
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_02305CC0:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x33
	bl strzcpy_gsi
	add r0, sp, #0x2d
	bl _strlwr
	add r1, sp, #0x2d
	add r0, r4, #0x144
	mov r2, #0x33
	bl strzcpy_gsi
	ldr r1, _02306290 ; =ov00_0231B4C4
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendUserInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305D08:
	ldrsb r1, [r5]
	cmp r1, #0
	bne _02305D28
	ldr r1, _02306284 ; =ov00_0231B6B4
	bl gpiSetErrorString
	add sp, sp, #0x130
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_02305D28:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy_gsi
	add r0, r4, #0x77
	add r1, sp, #0x2d
	add r0, r0, #0x100
	mov r2, #0x1f
	bl strzcpy_gsi
	add r0, r4, #0x77
	add r1, sp, #0
	add r0, r0, #0x100
	bl PasswordEncryptString
	ldr r1, _02306294 ; =ov00_0231B6C4
	add r2, sp, #0
	mov r0, r6
	bl GpiSendUserInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305D7C:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy_gsi
	ldr r1, _02306298 ; =ov00_0231B4CC
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305DAC:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy_gsi
	ldr r1, _0230629C ; =ov00_0231B4D8
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305DDC:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x4c
	bl strzcpy_gsi
	ldr r1, _023062A0 ; =ov00_0231B4F0
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305E0C:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0xb
	bl strzcpy_gsi
	ldr r1, _023062A4 ; =ov00_0231B4FC
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305E3C:
	mov r0, r5
	bl strlen
	cmp r0, #2
	beq _02305E64
	ldr r1, _023062A8 ; =ov00_0231B6D4
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x130
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_02305E64:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #3
	bl strzcpy_gsi
	ldr r1, _023062AC ; =ov00_0231B508
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305E94:
	ldrsb r1, [r5]
	cmp r1, #0
	blt _02305EB0
	cmp r1, #0x80
	bge _02305EB0
	ldr r0, _023062B0 ; =_020AED30
	ldrb r1, [r0, r1]
_02305EB0:
	mov r0, r1, lsl #0x18
	mov r0, r0, asr #0x18
	cmp r0, #0x4d
	add r2, sp, #0x2d
	bne _02305EDC
	ldr r0, _023062B4 ; =ov00_0231B60C
	ldrb r1, [r0]
	ldrb r0, [r0, #1]
	strb r1, [r2]
	strb r0, [r2, #1]
	b _02305F10
_02305EDC:
	cmp r0, #0x46
	bne _02305EFC
	ldr r0, _023062B8 ; =ov00_0231B610
	ldrb r1, [r0]
	ldrb r0, [r0, #1]
	strb r1, [r2]
	strb r0, [r2, #1]
	b _02305F10
_02305EFC:
	ldr r0, _023062BC ; =ov00_0231B614
	ldrb r1, [r0]
	ldrb r0, [r0, #1]
	strb r1, [r2]
	strb r0, [r2, #1]
_02305F10:
	ldr r1, _023062C0 ; =ov00_0231B53C
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305F30:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy_gsi
	ldr r1, _023062C4 ; =ov00_0231B4E4
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305F60:
	mov r0, r5
	bl atoi
	mov r2, r0
	ldr r1, _023062C8 ; =0x0000070D
	mov r0, r6
	bl gpiSetInfoi
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305F88:
	mov r0, r5
	bl atoi
	mov r2, r0
	ldr r1, _023062CC ; =0x0000070E
	mov r0, r6
	bl gpiSetInfoi
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305FB0:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy_gsi
	ldr r1, _023062D0 ; =ov00_0231B6EC
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02305FE0:
	mov r0, r5
	bl atoi
	mov r2, r0
	mov r0, r6
	mov r1, #0x710
	bl gpiSetInfoi
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306008:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy_gsi
	ldr r1, _023062D4 ; =ov00_0231B700
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306038:
	mov r0, r5
	bl atoi
	mov r2, r0
	ldr r1, _023062D8 ; =0x00000712
	mov r0, r6
	bl gpiSetInfoi
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306060:
	mov r0, r5
	bl atoi
	mov r2, r0
	ldr r1, _023062DC ; =0x00000714
	mov r0, r6
	bl gpiSetInfoi
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306088:
	mov r0, r5
	bl atoi
	mov r2, r0
	ldr r1, _023062E0 ; =0x00000715
	mov r0, r6
	bl gpiSetInfoi
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_023060B0:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy_gsi
	ldr r1, _023062E4 ; =ov00_0231B714
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_023060E0:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x33
	bl strzcpy_gsi
	ldr r1, _023062E8 ; =ov00_0231B54C
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306110:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy_gsi
	ldr r1, _023062EC ; =ov00_0231B554
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306140:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy_gsi
	ldr r1, _023062F0 ; =ov00_0231B55C
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306170:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy_gsi
	ldr r1, _023062F4 ; =ov00_0231B564
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_023061A0:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy_gsi
	ldr r1, _023062F8 ; =ov00_0231B56C
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_023061D0:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy_gsi
	ldr r1, _023062FC ; =ov00_0231B574
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306200:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy_gsi
	ldr r1, _02306300 ; =ov00_0231B57C
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306230:
	add r0, sp, #0x2d
	mov r1, r5
	mov r2, #0x100
	bl strzcpy_gsi
	ldr r1, _02306304 ; =ov00_0231B584
	add r2, sp, #0x2d
	mov r0, r6
	bl GpiSendLocalInfo
	cmp r0, #0
	beq _02306278
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
_02306260:
	ldr r1, _02306308 ; =ov00_0231B6A4
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x130
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_02306278:
	mov r0, #0
	add sp, sp, #0x130
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02306284: .word ov00_0231B6B4
_02306288: .word ov00_0231B4AC
_0230628C: .word ov00_0231B4B4
_02306290: .word ov00_0231B4C4
_02306294: .word ov00_0231B6C4
_02306298: .word ov00_0231B4CC
_0230629C: .word ov00_0231B4D8
_023062A0: .word ov00_0231B4F0
_023062A4: .word ov00_0231B4FC
_023062A8: .word ov00_0231B6D4
_023062AC: .word ov00_0231B508
_023062B0: .word _020AED30
_023062B4: .word ov00_0231B60C
_023062B8: .word ov00_0231B610
_023062BC: .word ov00_0231B614
_023062C0: .word ov00_0231B53C
_023062C4: .word ov00_0231B4E4
_023062C8: .word 0x0000070D
_023062CC: .word 0x0000070E
_023062D0: .word ov00_0231B6EC
_023062D4: .word ov00_0231B700
_023062D8: .word 0x00000712
_023062DC: .word 0x00000714
_023062E0: .word 0x00000715
_023062E4: .word ov00_0231B714
_023062E8: .word ov00_0231B54C
_023062EC: .word ov00_0231B554
_023062F0: .word ov00_0231B55C
_023062F4: .word ov00_0231B564
_023062F8: .word ov00_0231B56C
_023062FC: .word ov00_0231B574
_02306300: .word ov00_0231B57C
_02306304: .word ov00_0231B584
_02306308: .word ov00_0231B6A4
	arm_func_end GpiSetInfos

	arm_func_start GpiSendGetInfo
GpiSendGetInfo: ; 0x0230630C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	ldr r4, [r7]
	mov r5, r2
	mov r6, r1
	ldr r2, _02306394 ; =ov00_0231B720
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02306398 ; =ov00_0231B4A0
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r2, r6
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	mov r0, r7
	add r1, r4, #0x210
	ldr r2, _0230639C ; =ov00_0231B738
	bl gpiAppendStringToBuffer
	mov r2, r5
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	mov r0, r7
	add r1, r4, #0x210
	ldr r2, _023063A0 ; =ov00_0231B5D8
	bl gpiAppendStringToBuffer
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02306394: .word ov00_0231B720
_02306398: .word ov00_0231B4A0
_0230639C: .word ov00_0231B738
_023063A0: .word ov00_0231B5D8
	arm_func_end GpiSendGetInfo

	arm_func_start GpiGetInfo
GpiGetInfo: ; 0x023063A4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x1c
	mov r8, r0
	ldr r0, [r8]
	mov r4, #0
	str r4, [sp, #0x14]
	ldr r0, [r0, #0x100]
	cmp r2, #1
	moveq r4, #1
	cmp r0, #0
	ldr r5, [sp, #0x38]
	moveq r4, #0
	cmp r5, #0
	mov r7, r1
	mov r6, r3
	cmpne r4, #0
	beq _023064C4
	add r2, sp, #0x18
	mov r0, r8
	mov r1, r7
	bl GpiGetProfile
	cmp r0, #0
	ldrne r0, [sp, #0x18]
	ldrne r0, [r0, #0x10]
	cmpne r0, #0
	beq _023064C4
	mov r0, #0x204
	bl gsimalloc
	movs r4, r0
	bne _02306434
	ldr r1, _02306544 ; =ov00_0231B5A4
	mov r0, r8
	bl gpiSetErrorString
	add sp, sp, #0x1c
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02306434:
	ldr r0, [sp, #0x18]
	mov r1, r4
	ldr r0, [r0, #0x10]
	bl gpiInfoCacheToArg
	mov r2, #0
	ldr ip, [sp, #0x3c]
	stmia r4, {r2, r7}
	mov r0, #1
	stmia sp, {r0, r5}
	add r3, sp, #0x14
	mov r0, r8
	mov r1, #2
	str r5, [sp, #0xc]
	str ip, [sp, #0x10]
	str ip, [sp, #8]
	bl GpiAddOperation
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r2, [sp, #0x14]
	add r1, sp, #0xc
	ldr r5, [r2, #0x18]
	mov r0, r8
	str r2, [sp]
	mov r2, #0
	str r2, [sp, #4]
	mov r3, r4
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r1, [sp, #0x14]
	mov r0, r8
	bl GpiRemoveOperation
	b _02306518
_023064C4:
	str r6, [sp]
	ldr r4, [sp, #0x3c]
	str r5, [sp, #4]
	add r3, sp, #0x14
	mov r0, r8
	mov r1, #2
	mov r2, #0
	str r4, [sp, #8]
	bl GpiAddOperation
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r1, [sp, #0x14]
	mov r0, r8
	ldr r5, [r1, #0x18]
	mov r1, r7
	mov r2, r5
	bl GpiSendGetInfo
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02306518:
	cmp r6, #0
	beq _02306538
	mov r0, r8
	mov r1, r5
	bl GpiProcess
	cmp r0, #0
	addne sp, sp, #0x1c
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02306538:
	mov r0, #0
	add sp, sp, #0x1c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02306544: .word ov00_0231B5A4
	arm_func_end GpiGetInfo

	arm_func_start GpiSetInfoCache
GpiSetInfoCache: ; 0x02306548
	stmdb sp!, {r4, r5, r6, lr}
	ldr r0, [r0]
	mov r5, r1
	ldr r0, [r0, #0x100]
	mov r4, r2
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r0, r5
	bl GpiFreeInfoCache
	mov r0, #0xf0
	bl gsimalloc
	movs r6, r0
	str r0, [r5, #0x10]
	beq _0230660C
	mov lr, r4
	mov ip, #0xf
_0230658C:
	ldmia lr!, {r0, r1, r2, r3}
	stmia r6!, {r0, r1, r2, r3}
	subs ip, ip, #1
	bne _0230658C
	ldr r0, [r4]
	bl goastrdup
	ldr r1, [r5, #0x10]
	str r0, [r1]
	ldr r0, [r4, #4]
	bl goastrdup
	ldr r1, [r5, #0x10]
	str r0, [r1, #4]
	ldr r0, [r4, #8]
	bl goastrdup
	ldr r1, [r5, #0x10]
	str r0, [r1, #8]
	ldr r0, [r4, #0xc]
	bl goastrdup
	ldr r1, [r5, #0x10]
	str r0, [r1, #0xc]
	ldr r0, [r4, #0x10]
	bl goastrdup
	ldr r1, [r5, #0x10]
	str r0, [r1, #0x10]
	ldr r0, [r4, #0x14]
	bl goastrdup
	ldr r1, [r5, #0x10]
	str r0, [r1, #0x14]
	ldr r0, [r4, #0xc8]
	bl goastrdup
	ldr r1, [r5, #0x10]
	str r0, [r1, #0xc8]
_0230660C:
	ldr r0, [r5, #0x10]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end GpiSetInfoCache

	arm_func_start GpiFreeInfoCache
GpiFreeInfoCache: ; 0x02306620
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x10]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r0]
	bl gsifree
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #4]
	bl gsifree
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #4]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #8]
	bl gsifree
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #8]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #0xc]
	bl gsifree
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #0x10]
	bl gsifree
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #0x10]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #0x14]
	bl gsifree
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #0x14]
	ldr r0, [r4, #0x10]
	ldr r0, [r0, #0xc8]
	bl gsifree
	ldr r0, [r4, #0x10]
	mov r1, #0
	str r1, [r0, #0xc8]
	ldr r0, [r4, #0x10]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x10]
	ldmia sp!, {r4, pc}
	arm_func_end GpiFreeInfoCache

	arm_func_start GpiStatusInfoKeyFree
GpiStatusInfoKeyFree: ; 0x023066EC
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4]
	bl gsifree
	mov r0, #0
	str r0, [r4]
	ldr r0, [r4, #4]
	bl gsifree
	mov r0, #0
	str r0, [r4, #4]
	ldmia sp!, {r4, pc}
	arm_func_end GpiStatusInfoKeyFree

	arm_func_start GpiStatusInfoKeysInit
GpiStatusInfoKeysInit: ; 0x02306718
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r2, _02306758 ; =GpiStatusInfoKeyFree
	ldr r4, [r5]
	mov r0, #8
	mov r1, #1
	bl ArrayNew_Gsi
	str r0, [r4, #0x3b4]
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, _0230675C ; =ov00_0231B740
	mov r0, r5
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02306758: .word GpiStatusInfoKeyFree
_0230675C: .word ov00_0231B740
	arm_func_end GpiStatusInfoKeysInit

	arm_func_start GpiStatusInfoKeysDestroy
GpiStatusInfoKeysDestroy: ; 0x02306760
	stmdb sp!, {r4, lr}
	ldr r4, [r0]
	ldr r0, [r4, #0x3b4]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	bl ArrayFree_Gsi
	mov r0, #0
	str r0, [r4, #0x3b4]
	ldmia sp!, {r4, pc}
	arm_func_end GpiStatusInfoKeysDestroy

	arm_func_start GpiStatusInfoKeyCompFunc
GpiStatusInfoKeyCompFunc: ; 0x02306784
	ldr ip, _02306794 ; =strcmp
	ldr r0, [r0]
	ldr r1, [r1]
	bx ip
	.align 2, 0
_02306794: .word strcmp
	arm_func_end GpiStatusInfoKeyCompFunc

	arm_func_start GpiStatusInfoAddKey
GpiStatusInfoAddKey: ; 0x02306798
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r5, r1
	mov r4, r3
	cmp r2, #0
	bne _023067C4
	ldr r1, _02306814 ; =ov00_0231B750
	bl gpiSetErrorString
	add sp, sp, #8
	mov r0, #2
	ldmia sp!, {r3, r4, r5, pc}
_023067C4:
	cmp r4, #0
	bne _023067E0
	ldr r1, _02306818 ; =ov00_0231B764
	bl gpiSetErrorString
	add sp, sp, #8
	mov r0, #2
	ldmia sp!, {r3, r4, r5, pc}
_023067E0:
	mov r0, r2
	bl goastrdup
	str r0, [sp]
	mov r0, r4
	bl goastrdup
	str r0, [sp, #4]
	ldr r2, _0230681C ; =GpiStatusInfoKeyCompFunc
	add r1, sp, #0
	mov r0, r5
	bl ArrayInsertSorted_Gsi
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02306814: .word ov00_0231B750
_02306818: .word ov00_0231B764
_0230681C: .word GpiStatusInfoKeyCompFunc
	arm_func_end GpiStatusInfoAddKey

	arm_func_start GpiStatusInfoSetKey
GpiStatusInfoSetKey: ; 0x02306820
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0xc
	mov r6, r1
	mov r5, r3
	cmp r2, #0
	bne _0230684C
	ldr r1, _023068BC ; =ov00_0231B750
	bl gpiSetErrorString
	add sp, sp, #0xc
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, pc}
_0230684C:
	mov r0, r2
	bl goastrdup
	str r0, [sp, #4]
	mov r4, #1
	ldr r2, _023068C0 ; =GpiStatusInfoKeyCompFunc
	add r1, sp, #4
	mov r0, r6
	mov r3, #0
	str r4, [sp]
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _023068A4
	mov r0, r6
	bl ArrayNth_Gsi
	mov r4, r0
	ldr r0, [r4, #4]
	bl gsifree
	mov r0, r5
	bl goastrdup
	str r0, [r4, #4]
_023068A4:
	ldr r0, [sp, #4]
	bl gsifree
	mov r0, #0
	str r0, [sp, #4]
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_023068BC: .word ov00_0231B750
_023068C0: .word GpiStatusInfoKeyCompFunc
	arm_func_end GpiStatusInfoSetKey

	arm_func_start GpiStatusInfoCheckKey
GpiStatusInfoCheckKey: ; 0x023068C4
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0xc
	mov r5, r1
	mov r4, r3
	cmp r2, #0
	bne _023068F0
	ldr r1, _02306950 ; =ov00_0231B750
	bl gpiSetErrorString
	add sp, sp, #0xc
	mov r0, #2
	ldmia sp!, {r4, r5, pc}
_023068F0:
	mov r0, r2
	bl goastrdup
	str r0, [sp, #4]
	mov ip, #1
	ldr r2, _02306954 ; =GpiStatusInfoKeyCompFunc
	add r1, sp, #4
	mov r0, r5
	mov r3, #0
	str ip, [sp]
	bl ArraySearch
	mov r1, r0
	mvn r0, #0
	cmp r1, r0
	beq _02306938
	mov r0, r5
	bl ArrayNth_Gsi
	ldr r0, [r0, #4]
	str r0, [r4]
_02306938:
	ldr r0, [sp, #4]
	bl gsifree
	mov r0, #0
	str r0, [sp, #4]
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_02306950: .word ov00_0231B750
_02306954: .word GpiStatusInfoKeyCompFunc
	arm_func_end GpiStatusInfoCheckKey

	arm_func_start GpiSaveKeysToBuffer
GpiSaveKeysToBuffer: ; 0x02306958
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x48
	ldr fp, [r0]
	str r0, [sp]
	ldr r0, [fp, #0x3b4]
	str r1, [sp, #4]
	mov r8, #0
	bl ArrayLength
	mov r4, r0
	ldr r1, _02306C74 ; =ov00_0231B778
	add r0, sp, #8
	mov r2, r4
	bl OS_SPrintf
	cmp r4, #0
	mov sb, r8
	ble _02306AA4
	ldr r6, _02306C78 ; =0xAAAAAAAB
_0230699C:
	ldr r0, [fp, #0x3b4]
	mov r1, sb
	bl ArrayNth_Gsi
	mov r7, r0
	ldr sl, [r7]
	mov r0, sl
	bl strlen
	umull r1, r2, r0, r6
	mov r2, r2, lsr #1
	mov r1, #3
	umull r2, r3, r1, r2
	subs r2, r0, r2
	mov r0, sl
	beq _02306A0C
	bl strlen
	mov r5, r0
	mov r0, sl
	bl strlen
	mov r2, r0, lsl #2
	umull r1, r0, r2, r6
	umull r1, r2, r5, r6
	mov r2, r2, lsr #1
	mov r1, #3
	umull r2, r3, r1, r2
	sub r2, r5, r2
	rsb r1, r2, #4
	add r5, r1, r0, lsr #1
	b _02306A1C
_02306A0C:
	bl strlen
	mov r1, r0, lsl #2
	umull r0, r5, r1, r6
	mov r5, r5, lsr #1
_02306A1C:
	ldr sl, [r7, #4]
	mov r0, sl
	bl strlen
	umull r1, r2, r0, r6
	mov r2, r2, lsr #1
	mov r1, #3
	umull r2, r3, r1, r2
	subs r2, r0, r2
	mov r0, sl
	beq _02306A7C
	bl strlen
	mov r7, r0
	mov r0, sl
	bl strlen
	mov r2, r0, lsl #2
	umull r1, r0, r2, r6
	umull r1, r2, r7, r6
	mov r2, r2, lsr #1
	mov r1, #3
	umull r2, r3, r1, r2
	sub r2, r7, r2
	rsb r1, r2, #4
	add r2, r1, r0, lsr #1
	b _02306A8C
_02306A7C:
	bl strlen
	mov r1, r0, lsl #2
	umull r0, r2, r1, r6
	mov r2, r2, lsr #1
_02306A8C:
	add r0, r5, #2
	add r0, r0, r2
	add sb, sb, #1
	cmp sb, r4
	add r8, r8, r0
	blt _0230699C
_02306AA4:
	add r0, sp, #8
	bl strlen
	add r0, r8, r0
	add r0, r0, #1
	bl gsimalloc
	ldr r1, [sp, #4]
	cmp r0, #0
	str r0, [r1]
	bne _02306AE0
	ldr r1, _02306C7C ; =ov00_0231B740
	ldr r0, [sp]
	bl gpiSetErrorString
	add sp, sp, #0x48
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02306AE0:
	add r1, sp, #8
	bl OS_SPrintf
	ldr r1, [sp, #4]
	cmp r4, #0
	ldr r1, [r1]
	mov sl, #0
	add r7, r1, r0
	ble _02306C68
	ldr r5, _02306C78 ; =0xAAAAAAAB
_02306B04:
	ldr r0, [fp, #0x3b4]
	mov r1, sl
	bl ArrayNth_Gsi
	mov r8, r0
	ldr r1, _02306C80 ; =ov00_0231B784
	mov r0, r7
	bl strcat
	ldr r6, [r8]
	add r7, r7, #1
	mov r0, r6
	bl strlen
	mov r2, r0
	mov r0, r6
	mov r1, r7
	mov r3, #2
	bl B64Encode
	ldr sb, [r8]
	mov r0, sb
	bl strlen
	umull r1, r2, r0, r5
	mov r2, r2, lsr #1
	mov r1, #3
	umull r2, r3, r1, r2
	subs r2, r0, r2
	mov r0, sb
	beq _02306BA8
	bl strlen
	mov r6, r0
	mov r0, sb
	bl strlen
	mov r2, r0, lsl #2
	umull r1, r0, r2, r5
	umull r1, r2, r6, r5
	mov r2, r2, lsr #1
	mov r1, #3
	umull r2, r3, r1, r2
	sub r2, r6, r2
	rsb r1, r2, #4
	add r0, r1, r0, lsr #1
	add r7, r7, r0
	b _02306BB8
_02306BA8:
	bl strlen
	mov r1, r0, lsl #2
	umull r0, r2, r1, r5
	add r7, r7, r2, lsr #1
_02306BB8:
	ldr r1, _02306C80 ; =ov00_0231B784
	mov r0, r7
	bl strcat
	ldr r6, [r8, #4]
	add r7, r7, #1
	mov r0, r6
	bl strlen
	mov r2, r0
	mov r0, r6
	mov r1, r7
	mov r3, #2
	bl B64Encode
	ldr r8, [r8, #4]
	mov r0, r8
	bl strlen
	umull r1, r2, r0, r5
	mov r2, r2, lsr #1
	mov r1, #3
	umull r2, r3, r1, r2
	subs r2, r0, r2
	mov r0, r8
	beq _02306C4C
	bl strlen
	mov r6, r0
	mov r0, r8
	bl strlen
	mov r1, r0, lsl #2
	umull r0, r3, r1, r5
	umull r0, r1, r6, r5
	mov r1, r1, lsr #1
	mov r0, #3
	umull r1, r2, r0, r1
	sub r1, r6, r1
	rsb r0, r1, #4
	add r0, r0, r3, lsr #1
	add r7, r7, r0
	b _02306C5C
_02306C4C:
	bl strlen
	mov r1, r0, lsl #2
	umull r0, r2, r1, r5
	add r7, r7, r2, lsr #1
_02306C5C:
	add sl, sl, #1
	cmp sl, r4
	blt _02306B04
_02306C68:
	mov r0, #0
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02306C74: .word ov00_0231B778
_02306C78: .word 0xAAAAAAAB
_02306C7C: .word ov00_0231B740
_02306C80: .word ov00_0231B784
	arm_func_end GpiSaveKeysToBuffer

	arm_func_start GpiFailedOpCallback
GpiFailedOpCallback: ; 0x02306C84
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r6, r1
	ldr r2, [r6, #0xc]
	ldr r1, [r6, #0x10]
	mov r7, r0
	str r2, [sp, #8]
	str r1, [sp, #0xc]
	cmp r2, #0
	ldr r4, [r7]
	beq _02307028
	ldr r0, [r6]
	cmp r0, #6
	addls pc, pc, r0, lsl #2
	b _02307028
_02306CC0: ; jump table
	b _02306CDC ; case 0
	b _02306D68 ; case 1
	b _02306E60 ; case 2
	b _02306ECC ; case 3
	b _02306F54 ; case 4
	b _02306DE4 ; case 5
	b _02306FC0 ; case 6
_02306CDC:
	mov r0, #0x20
	bl gsimalloc
	movs r5, r0
	bne _02306D04
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306D04:
	mov r1, #0
	mov r2, #0x20
	bl memset
	ldr r1, [r6, #0x1c]
	ldr r0, _02307038 ; =0x00000201
	str r1, [r5]
	ldr r1, [r4, #0x5b8]
	cmp r1, r0
	bne _02306D38
	ldr r1, [r4, #0x1a0]
	mov r0, #0
	str r1, [r5, #4]
	str r0, [r4, #0x1a0]
_02306D38:
	add r1, sp, #8
	mov r0, r7
	mov r3, r5
	str r6, [sp]
	mov r2, #0
	str r2, [sp, #4]
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306D68:
	mov r0, #8
	bl gsimalloc
	movs r3, r0
	bne _02306D90
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306D90:
	mov r2, #0
	strb r2, [r3]
	strb r2, [r3, #1]
	strb r2, [r3, #2]
	strb r2, [r3, #3]
	strb r2, [r3, #4]
	strb r2, [r3, #5]
	strb r2, [r3, #6]
	strb r2, [r3, #7]
	ldr r0, [r6, #0x1c]
	add r1, sp, #8
	str r0, [r3]
	str r6, [sp]
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306DE4:
	mov r0, #8
	bl gsimalloc
	movs r3, r0
	bne _02306E0C
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306E0C:
	mov r2, #0
	strb r2, [r3]
	strb r2, [r3, #1]
	strb r2, [r3, #2]
	strb r2, [r3, #3]
	strb r2, [r3, #4]
	strb r2, [r3, #5]
	strb r2, [r3, #6]
	strb r2, [r3, #7]
	ldr r0, [r6, #0x1c]
	add r1, sp, #8
	str r0, [r3]
	str r6, [sp]
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306E60:
	mov r0, #0x204
	bl gsimalloc
	movs r4, r0
	bne _02306E88
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306E88:
	mov r1, #0
	mov r2, #0x204
	bl memset
	ldr r0, [r6, #0x1c]
	add r1, sp, #8
	str r0, [r4]
	mov r0, r7
	mov r3, r4
	str r6, [sp]
	mov r2, #0
	str r2, [sp, #4]
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306ECC:
	mov r0, #0x10
	bl gsimalloc
	movs r3, r0
	bne _02306EF4
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306EF4:
	mov r2, r3
	mov r1, #4
	mov r0, #0
_02306F00:
	strb r0, [r2]
	strb r0, [r2, #1]
	strb r0, [r2, #2]
	strb r0, [r2, #3]
	add r2, r2, #4
	subs r1, r1, #1
	bne _02306F00
	ldr r0, [r6, #0x1c]
	mov r2, #0
	str r0, [r3]
	str r2, [r3, #0xc]
	str r6, [sp]
	add r1, sp, #8
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306F54:
	mov r0, #4
	bl gsimalloc
	movs r3, r0
	bne _02306F7C
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306F7C:
	mov r2, #0
	strb r2, [r3]
	strb r2, [r3, #1]
	strb r2, [r3, #2]
	strb r2, [r3, #3]
	ldr r0, [r6, #0x1c]
	add r1, sp, #8
	str r0, [r3]
	str r6, [sp]
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _02307028
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306FC0:
	mov r0, #4
	bl gsimalloc
	movs r3, r0
	bne _02306FE8
	ldr r1, _02307034 ; =ov00_0231B788
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02306FE8:
	mov r2, #0
	strb r2, [r3]
	strb r2, [r3, #1]
	strb r2, [r3, #2]
	strb r2, [r3, #3]
	ldr r0, [r6, #0x1c]
	add r1, sp, #8
	str r0, [r3]
	str r6, [sp]
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
_02307028:
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02307034: .word ov00_0231B788
_02307038: .word 0x00000201
	arm_func_end GpiFailedOpCallback

	arm_func_start GpiAddOperation
GpiAddOperation: ; 0x0230703C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	mov r0, #0x24
	mov r7, r1
	mov r6, r2
	mov r5, r3
	ldr r4, [r8]
	bl gsimalloc
	cmp r0, #0
	bne _02307078
	ldr r1, _023070F0 ; =ov00_0231B788
	mov r0, r8
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_02307078:
	str r7, [r0]
	ldr r1, [sp, #0x18]
	str r6, [r0, #4]
	str r1, [r0, #8]
	mov r1, #0
	str r1, [r0, #0x14]
	cmp r7, #0
	moveq r1, #1
	streq r1, [r0, #0x18]
	beq _023070C0
	ldr r2, [r4, #0x234]
	add r1, r2, #1
	str r1, [r4, #0x234]
	str r2, [r0, #0x18]
	ldr r1, [r4, #0x234]
	cmp r1, #2
	movlt r1, #2
	strlt r1, [r4, #0x234]
_023070C0:
	mov r3, #0
	ldr r2, [sp, #0x1c]
	str r3, [r0, #0x1c]
	ldr r1, [sp, #0x20]
	str r2, [r0, #0xc]
	str r1, [r0, #0x10]
	ldr r1, [r4, #0x5c4]
	str r1, [r0, #0x20]
	str r0, [r4, #0x5c4]
	str r0, [r5]
	mov r0, r3
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_023070F0: .word ov00_0231B788
	arm_func_end GpiAddOperation

	arm_func_start GpiDestroyOperation
GpiDestroyOperation: ; 0x023070F4
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	ldr r1, [r4]
	ldr r2, [r0]
	cmp r1, #3
	bne _02307150
	ldr r0, [r2, #0x238]
	ldr r5, [r4, #4]
	sub r0, r0, #1
	str r0, [r2, #0x238]
	ldr r0, [r5, #4]
	mov r1, #2
	bl shutdown
	ldr r0, [r5, #4]
	bl SocketClose
	ldr r0, [r5, #0x18]
	bl gsifree
	mov r0, #0
	str r0, [r5, #0x18]
	ldr r0, [r5, #8]
	bl gsifree
	mov r0, #0
	str r0, [r5, #8]
_02307150:
	ldr r0, [r4, #4]
	bl gsifree
	mov r1, #0
	mov r0, r4
	str r1, [r4, #4]
	bl gsifree
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GpiDestroyOperation

	arm_func_start GpiRemoveOperation
GpiRemoveOperation: ; 0x0230716C
	stmdb sp!, {r3, lr}
	ldr r3, [r0]
	mov ip, #0
	ldr r2, [r3, #0x5c4]
	cmp r2, #0
	ldmeqia sp!, {r3, pc}
_02307184:
	cmp r2, r1
	bne _023071A8
	cmp ip, #0
	ldreq r2, [r2, #0x20]
	streq r2, [r3, #0x5c4]
	ldrne r2, [r1, #0x20]
	strne r2, [ip, #0x20]
	bl GpiDestroyOperation
	ldmia sp!, {r3, pc}
_023071A8:
	mov ip, r2
	ldr r2, [r2, #0x20]
	cmp r2, #0
	bne _02307184
	ldmia sp!, {r3, pc}
	arm_func_end GpiRemoveOperation

	arm_func_start GpiFindOperationByID
GpiFindOperationByID: ; 0x023071BC
	ldr r0, [r0]
	ldr r3, [r0, #0x5c4]
	cmp r3, #0
	beq _023071F4
_023071CC:
	ldr r0, [r3, #0x18]
	cmp r0, r2
	bne _023071E8
	cmp r1, #0
	strne r3, [r1]
	mov r0, #1
	bx lr
_023071E8:
	ldr r3, [r3, #0x20]
	cmp r3, #0
	bne _023071CC
_023071F4:
	cmp r1, #0
	movne r0, #0
	strne r0, [r1]
	mov r0, #0
	bx lr
	arm_func_end GpiFindOperationByID

	arm_func_start GpiOperationsAreBlocking
GpiOperationsAreBlocking: ; 0x02307208
	ldr r0, [r0]
	ldr r1, [r0, #0x5c4]
	cmp r1, #0
	beq _0230723C
_02307218:
	ldr r0, [r1, #8]
	cmp r0, #0
	ldrne r0, [r1]
	cmpne r0, #3
	movne r0, #1
	bxne lr
	ldr r1, [r1, #0x20]
	cmp r1, #0
	bne _02307218
_0230723C:
	mov r0, #0
	bx lr
	arm_func_end GpiOperationsAreBlocking

	arm_func_start GpiProcessOperation
GpiProcessOperation: ; 0x02307244
	stmdb sp!, {r4, lr}
	mov r4, r1
	ldr r3, [r4]
	mov ip, #0
	cmp r3, #6
	addls pc, pc, r3, lsl #2
	b _023072C0
_02307260: ; jump table
	b _0230727C ; case 0
	b _02307288 ; case 1
	b _023072A0 ; case 2
	b _023072C0 ; case 3
	b _023072AC ; case 4
	b _02307294 ; case 5
	b _023072B8 ; case 6
_0230727C:
	bl GpiProcessConnect
	mov ip, r0
	b _023072C0
_02307288:
	bl gpiProcessNewProfile
	mov ip, r0
	b _023072C0
_02307294:
	bl GpiProcessDeleteProfle
	mov ip, r0
	b _023072C0
_023072A0:
	bl GpiProcessGetInfo
	mov ip, r0
	b _023072C0
_023072AC:
	bl GpiProcessRegisterUniqueNick
	mov ip, r0
	b _023072C0
_023072B8:
	bl GpiProcessRegisterCdKey
	mov ip, r0
_023072C0:
	cmp ip, #0
	strne ip, [r4, #0x1c]
	mov r0, ip
	ldmia sp!, {r4, pc}
	arm_func_end GpiProcessOperation

	arm_func_start GpiProcessPeerInitiatingConnection
GpiProcessPeerInitiatingConnection: ; 0x023072D0
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x14
	mov r7, r0
	ldr r4, [r7]
	movs r6, r1
	addeq sp, sp, #0x14
	mov r3, #0
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, pc}
	ldr r2, [r6]
	cmp r2, #0x6a
	cmpne r2, #0x64
	addeq sp, sp, #0x14
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, pc}
	sub r2, r2, #0x65
	cmp r2, #3
	addls pc, pc, r2, lsl #2
	b _02307568
_0230731C: ; jump table
	b _02307568 ; case 0
	b _0230732C ; case 1
	b _02307340 ; case 2
	b _0230749C ; case 3
_0230732C:
	bl GpiPeerStartConnect
	cmp r0, #0
	beq _02307568
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307340:
	ldrh r1, [r6, #0xc]
	ldr r0, [r6, #8]
	add r2, sp, #8
	bl GsUdpEngineGetPeerState
	ldr r0, [sp, #8]
	cmp r0, #1
	bne _02307568
	ldr r1, [r6, #0x10]
	add r2, sp, #0xc
	mov r0, r7
	mov r5, #1
	bl GpiGetProfile
	cmp r0, #0
	bne _02307390
	ldr r1, _023075B8 ; =ov00_0231B798
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307390:
	ldr r2, _023075BC ; =ov00_0231B7B4
	mov r0, r7
	add r1, r6, #0x2c
	bl gpiAppendStringToBuffer
	ldr r2, _023075C0 ; =ov00_0231B7BC
	mov r0, r7
	add r1, r6, #0x2c
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x1a0]
	mov r0, r7
	add r1, r6, #0x2c
	bl gpiAppendIntToBuffer
	ldr r2, _023075C4 ; =ov00_0231B7C4
	mov r0, r7
	add r1, r6, #0x2c
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r6, #0x2c
	add r2, r4, #0x110
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r6, #0x2c
	ldr r2, _023075C8 ; =ov00_0231B7CC
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r6, #0x2c
	ldr r2, [sp, #0xc]
	ldr r2, [r2, #0x1c]
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r6, #0x2c
	ldr r2, _023075CC ; =ov00_0231B7D4
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x5d4]
	cmp r2, #0
	beq _02307454
	ldr r3, [r6, #0x10]
	mov r0, #0
_02307428:
	ldr r1, [r2, #0x10]
	cmp r1, r3
	bne _02307448
	cmp r2, r6
	beq _02307448
	ldr r1, [r2]
	cmp r1, #0x67
	movle r5, r0
_02307448:
	ldr r2, [r2, #0x4c]
	cmp r2, #0
	bne _02307428
_02307454:
	cmp r5, #0
	beq _02307490
	ldr r0, [sp, #0xc]
	ldr r0, [r0, #0x1c]
	bl gsifree
	ldr r0, [sp, #0xc]
	mov r1, #0
	str r1, [r0, #0x1c]
	ldr r0, [sp, #0xc]
	bl GpiCanFreeProfile
	cmp r0, #0
	beq _02307490
	ldr r1, [sp, #0xc]
	mov r0, r7
	bl GpiRemoveProfile
_02307490:
	mov r0, #0x68
	str r0, [r6]
	b _02307568
_0230749C:
	ldr r0, [r6, #0x1c]
	cmp r0, #0
	beq _023074B4
	ldr r1, _023075CC ; =ov00_0231B7D4
	bl strstr
	mov r3, r0
_023074B4:
	cmp r3, #0
	beq _02307568
	mov r0, #0
	strb r0, [r3]
	ldr r4, [r6, #0x1c]
	ldr r1, _023075D0 ; =ov00_0231B7DC
	mov r0, r4
	mov r2, #7
	bl strncmp
	cmp r0, #0
	bne _02307528
	ldr r0, [r6, #0x18]
	add r0, r0, #1
	str r0, [r6, #0x18]
	cmp r0, #1
	ble _0230750C
	ldr r1, _023075D4 ; =ov00_0231B7E4
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, pc}
_0230750C:
	mov r0, r7
	mov r1, r6
	bl GpiPeerGetSig
	cmp r0, #0
	beq _02307558
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307528:
	ldr r1, _023075D8 ; =ov00_0231B808
	mov r0, r4
	mov r2, #6
	bl strncmp
	cmp r0, #0
	beq _02307558
	ldr r1, _023075DC ; =ov00_0231B810
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307558:
	mov r0, #0x69
	str r0, [r6]
	mov r0, #0
	str r0, [r6, #0x24]
_02307568:
	ldr r0, [r6, #0x34]
	cmp r0, #0
	ble _023075AC
	add r1, sp, #0x10
	mov r0, #1
	str r1, [sp]
	str r0, [sp, #4]
	ldrh r2, [r6, #0xc]
	ldr r1, [r6, #8]
	mov r0, r7
	add r3, r6, #0x2c
	bl GpiSendBufferToPeer
	ldr r1, [sp, #0x10]
	cmp r1, #0
	cmpeq r0, #0
	movne r0, #0x6a
	strne r0, [r6]
_023075AC:
	mov r0, #0
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_023075B8: .word ov00_0231B798
_023075BC: .word ov00_0231B7B4
_023075C0: .word ov00_0231B7BC
_023075C4: .word ov00_0231B7C4
_023075C8: .word ov00_0231B7CC
_023075CC: .word ov00_0231B7D4
_023075D0: .word ov00_0231B7DC
_023075D4: .word ov00_0231B7E4
_023075D8: .word ov00_0231B808
_023075DC: .word ov00_0231B810
	arm_func_end GpiProcessPeerInitiatingConnection

	arm_func_start GpiProcessPeerAcceptingConnection
GpiProcessPeerAcceptingConnection: ; 0x023075E0
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x184
	mov r4, r1
	ldr r1, [r4]
	mov r5, r0
	cmp r1, #0x68
	ldr r7, [r5]
	addne sp, sp, #0x184
	movne r0, #3
	ldmneia sp!, {r4, r5, r6, r7, pc}
	ldrh r1, [r4, #0xc]
	ldr r0, [r4, #8]
	add r2, sp, #0xc
	bl GsUdpEngineGetPeerState
	ldr r0, [sp, #0xc]
	cmp r0, #3
	bne _02307638
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_02307638:
	ldr r0, [r4, #0x1c]
	ldr r1, _02307804 ; =ov00_0231B7D4
	bl strstr
	cmp r0, #0
	beq _023077F8
	mov r1, #0
	strb r1, [r0]
	ldr r6, [r4, #0x1c]
	ldr r1, _02307808 ; =ov00_0231B7B4
	mov r0, r6
	mov r2, #6
	bl strncmp
	cmp r0, #0
	bne _023077DC
	ldr r1, _0230780C ; =ov00_0231B7BC
	add r2, sp, #0x71
	mov r0, r6
	mov r3, #0x10
	bl GpiValueForKey
	cmp r0, #0
	bne _023076A0
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_023076A0:
	add r0, sp, #0x71
	bl atoi
	mov r6, r0
	ldr r0, [r4, #0x1c]
	ldr r1, _02307810 ; =ov00_0231B7C4
	add r2, sp, #0x52
	mov r3, #0x1f
	bl GpiValueForKey
	cmp r0, #0
	bne _023076DC
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_023076DC:
	ldr r0, [r4, #0x1c]
	ldr r1, _02307814 ; =ov00_0231B7CC
	add r2, sp, #0x31
	mov r3, #0x21
	bl GpiValueForKey
	cmp r0, #0
	bne _0230770C
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_0230770C:
	str r6, [sp]
	add r2, r7, #0x77
	ldr r3, [r7, #0x1a0]
	ldr r1, _02307818 ; =ov00_0231B830
	add r0, sp, #0x81
	add r2, r2, #0x100
	bl OS_SPrintf
	add r0, sp, #0x81
	bl strlen
	mov r1, r0
	add r0, sp, #0x81
	add r2, sp, #0x10
	bl MD5Digest
	add r0, sp, #0x31
	add r1, sp, #0x10
	bl strcmp
	cmp r0, #0
	beq _023077AC
	ldr r2, _0230781C ; =ov00_0231B7DC
	mov r0, r5
	add r1, r4, #0x2c
	bl gpiAppendStringToBuffer
	ldr r2, _02307804 ; =ov00_0231B7D4
	mov r0, r5
	add r1, r4, #0x2c
	bl gpiAppendStringToBuffer
	add r1, sp, #8
	mov r0, #1
	str r1, [sp]
	str r0, [sp, #4]
	ldrh r2, [r4, #0xc]
	ldr r1, [r4, #8]
	mov r0, r5
	add r3, r4, #0x2c
	bl GpiSendBufferToPeer
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_023077AC:
	ldr r2, _02307820 ; =ov00_0231B808
	mov r0, r5
	add r1, r4, #0x2c
	bl gpiAppendStringToBuffer
	ldr r2, _02307804 ; =ov00_0231B7D4
	mov r0, r5
	add r1, r4, #0x2c
	bl gpiAppendStringToBuffer
	mov r0, #0x69
	str r0, [r4]
	str r6, [r4, #0x10]
	b _023077F0
_023077DC:
	mov r0, #0x6a
	str r0, [r4]
	add sp, sp, #0x184
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, pc}
_023077F0:
	mov r0, #0
	str r0, [r4, #0x24]
_023077F8:
	mov r0, #0
	add sp, sp, #0x184
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_02307804: .word ov00_0231B7D4
_02307808: .word ov00_0231B7B4
_0230780C: .word ov00_0231B7BC
_02307810: .word ov00_0231B7C4
_02307814: .word ov00_0231B7CC
_02307818: .word ov00_0231B830
_0230781C: .word ov00_0231B7DC
_02307820: .word ov00_0231B808
	arm_func_end GpiProcessPeerAcceptingConnection

	arm_func_start GpiPeerSendMessages
GpiPeerSendMessages: ; 0x02307824
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0xc
	movs r8, r1
	mov sb, r0
	addeq sp, sp, #0xc
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, [r8, #0x34]
	cmp r0, #0
	addne sp, sp, #0xc
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, [r8, #0x3c]
	bl ArrayLength
	cmp r0, #0
	beq _023078F0
	mov sl, #0
	mov r7, sl
	add r5, sp, #8
	mov r4, sl
_02307874:
	ldr r0, [r8, #0x3c]
	mov r1, r7
	bl ArrayNth_Gsi
	mov r6, r0
	str r5, [sp]
	str r4, [sp, #4]
	ldrh r2, [r8, #0xc]
	ldr r1, [r8, #8]
	mov r0, sb
	mov r3, r6
	bl GpiSendBufferToPeer
	ldr r1, [sp, #8]
	cmp r1, #0
	cmpeq r0, #0
	beq _023078C4
	mov r0, #0x6a
	str r0, [r8]
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_023078C4:
	ldr r1, [r6, #0xc]
	ldr r0, [r6, #8]
	cmp r1, r0
	bne _023078F0
	ldr r0, [r8, #0x3c]
	mov r1, sl
	bl ArrayDeleteAt_Gsi
	ldr r0, [r8, #0x3c]
	bl ArrayLength
	cmp r0, #0
	bne _02307874
_023078F0:
	mov r0, #0
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end GpiPeerSendMessages

	arm_func_start GpiProcessPeerConnected
GpiProcessPeerConnected: ; 0x023078FC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x2c
	mov r7, r0
	ldr r5, [r7]
	movs r6, r1
	addeq sp, sp, #0x2c
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r6, #0x34]
	cmp r1, #0
	beq _0230796C
	add r2, sp, #0x24
	mov r1, #1
	str r2, [sp]
	str r1, [sp, #4]
	ldrh r2, [r6, #0xc]
	ldr r1, [r6, #8]
	add r3, r6, #0x2c
	bl GpiSendBufferToPeer
	ldr r1, [sp, #0x24]
	cmp r1, #0
	cmpeq r0, #0
	beq _0230796C
	mov r0, #0x6a
	str r0, [r6]
	add sp, sp, #0x2c
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230796C:
	ldr r0, [r6, #0x34]
	cmp r0, #0
	bne _023079A4
	mov r0, r7
	mov r1, r6
	bl GpiPeerSendMessages
	cmp r0, #0
	addne sp, sp, #0x2c
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r6]
	cmp r0, #0x6a
	addeq sp, sp, #0x2c
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023079A4:
	ldr r0, [r6, #0x24]
	cmp r0, #0
	ble _023079C4
	mov r0, #0
	bl time_gsi
	add r0, r0, #0x710
	add r0, r0, #0x2000
	str r0, [r6, #0x14]
_023079C4:
	mov sb, #0
	mov sl, #2
	add fp, sp, #0x1c
	add r4, sp, #0x10
_023079D4:
	mov r0, r7
	add r1, r6, #0x1c
	add r2, sp, #0x18
	add r3, sp, #0x14
	str r4, [sp]
	bl gpiReadMessageFromBuffer
	cmp r0, #0
	addne sp, sp, #0x2c
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, [sp, #0x18]
	cmp r2, #0
	beq _02307C38
	ldr r1, [sp, #0x14]
	cmp r1, #0x69
	bgt _02307A54
	cmp r1, #0x68
	blt _02307A28
	beq _02307BD4
	cmp r1, #0x69
	beq _02307BF0
	b _02307C2C
_02307A28:
	cmp r1, #5
	bgt _02307A48
	cmp r1, #1
	blt _02307C2C
	beq _02307A98
	cmp r1, #5
	beq _02307B1C
	b _02307C2C
_02307A48:
	cmp r1, #0x66
	beq _02307BB0
	b _02307C2C
_02307A54:
	cmp r1, #0xc9
	bgt _02307A6C
	bge _02307C0C
	cmp r1, #0xc8
	beq _02307C0C
	b _02307C2C
_02307A6C:
	sub r0, r1, #0xca
	cmp r0, #6
	addls pc, pc, r0, lsl #2
	b _02307C2C
_02307A7C: ; jump table
	b _02307C0C ; case 0
	b _02307C0C ; case 1
	b _02307C0C ; case 2
	b _02307C0C ; case 3
	b _02307C0C ; case 4
	b _02307C0C ; case 5
	b _02307C0C ; case 6
_02307A98:
	ldr r1, [r5, #0x1c0]
	ldr r0, [r5, #0x1c4]
	str r1, [sp, #0x1c]
	str r0, [sp, #0x20]
	cmp r1, #0
	beq _02307C2C
	mov r0, #0xc
	bl gsimalloc
	movs r8, r0
	bne _02307AD8
	ldr r1, _02307C70 ; =ov00_0231B838
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x2c
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307AD8:
	ldr r0, [r6, #0x10]
	str r0, [r8]
	ldr r0, [sp, #0x18]
	bl goastrdup
	str r0, [r8, #8]
	mov r0, #0
	bl time_gsi
	str r0, [r8, #4]
	mov r3, r8
	mov r0, r7
	stmia sp, {sb, sl}
	ldmia fp, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _02307C2C
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307B1C:
	ldr r1, [r5, #0x1c8]
	ldr r0, [r5, #0x1cc]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	cmp r1, #0
	beq _02307C2C
	mov r0, #0xc
	bl gsimalloc
	movs r8, r0
	bne _02307B5C
	ldr r1, _02307C70 ; =ov00_0231B838
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x2c
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307B5C:
	ldr r0, [r6, #0x10]
	str r0, [r8]
	ldr r0, [sp, #0x18]
	bl goastrdup
	str r0, [r8, #8]
	mov r0, #0
	bl time_gsi
	str r0, [r8, #4]
	mov r0, #0
	str r0, [sp]
	mov r0, #2
	str r0, [sp, #4]
	add r1, sp, #8
	mov r3, r8
	mov r0, r7
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _02307C2C
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307BB0:
	mov r0, #0
	str r0, [sp]
	str r0, [sp, #4]
	ldr r1, [r6, #0x10]
	ldr r3, _02307C74 ; =ov00_0231B848
	mov r0, r7
	mov r2, #0x67
	bl GpiSendBuddyMessage
	b _02307C2C
_02307BD4:
	mov r0, r7
	mov r1, r6
	bl GpiBuddyHandleKeyRequest
	cmp r0, #0
	beq _02307C2C
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307BF0:
	mov r0, r7
	mov r1, r6
	bl GpiBuddyHandleKeyReply
	cmp r0, #0
	beq _02307C2C
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02307C0C:
	str r2, [sp]
	mov r2, r1
	ldr r1, [sp, #0x10]
	mov r0, r7
	str r1, [sp, #4]
	mov r1, r6
	ldr r3, [r6, #0x1c]
	bl gpiHandleTransferMessage
_02307C2C:
	mov r0, r7
	add r1, r6, #0x1c
	bl gpiClipBufferToPosition
_02307C38:
	ldr r0, [sp, #0x18]
	cmp r0, #0
	bne _023079D4
	ldrh r1, [r6, #0xc]
	ldr r0, [r6, #8]
	add r2, sp, #0x28
	bl GsUdpEngineGetPeerState
	ldr r0, [sp, #0x28]
	cmp r0, #3
	moveq r0, #0x6a
	streq r0, [r6]
	mov r0, #0
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02307C70: .word ov00_0231B838
_02307C74: .word ov00_0231B848
	arm_func_end GpiProcessPeerConnected

	arm_func_start GpiCheckTimedOutPeerOperations
GpiCheckTimedOutPeerOperations: ; 0x02307C78
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x10
	movs r7, r1
	ldr r6, [r7, #0x44]
	mov r8, r0
	addeq sp, sp, #0x10
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	mov r5, #0x10
	mov r4, #0
	add sb, sp, #8
	b _02307D28
_02307CA4:
	ldr r0, [r6]
	cmp r0, #2
	beq _02307D24
	bl current_time_gsi
	ldr r1, [r6, #0x14]
	cmp r0, r1
	bls _02307D24
	ldr r0, [r6, #8]
	cmp r0, #0
	beq _02307D24
	ldr r0, [r6, #0x10]
	cmp r0, #0x68
	bne _02307D18
	mov r0, r5
	bl gsimalloc
	ldmib r6, {r1, r2}
	mov r3, r0
	str r4, [r3, #4]
	str r4, [r3, #0xc]
	str r4, [r3, #8]
	ldr r0, [r7, #0x10]
	str r2, [sp, #8]
	str r0, [r3]
	str r4, [sp]
	str r1, [sp, #0xc]
	mov r0, r8
	str r4, [sp, #4]
	ldmia sb, {r1, r2}
	bl GpiAddCallback
_02307D18:
	mov r0, r7
	mov r1, r6
	bl GpiPeerRemoveOp
_02307D24:
	ldr r6, [r6, #0xc]
_02307D28:
	cmp r6, #0
	ldrne r0, [r7, #0x48]
	cmpne r6, r0
	bne _02307CA4
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end GpiCheckTimedOutPeerOperations

	arm_func_start GpiProcessPeer
GpiProcessPeer: ; 0x02307D40
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r1
	ldr r2, [r5]
	mov r6, r0
	cmp r2, #0x64
	mov r4, #0
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, pc}
	cmp r2, #0x69
	beq _02307D88
	ldr r2, [r5, #4]
	cmp r2, #0
	beq _02307D80
	bl GpiProcessPeerInitiatingConnection
	mov r4, r0
	b _02307D88
_02307D80:
	bl GpiProcessPeerAcceptingConnection
	mov r4, r0
_02307D88:
	cmp r4, #0
	ldreq r0, [r5]
	cmpeq r0, #0x69
	bne _02307DB4
	mov r0, r6
	mov r1, r5
	bl GpiProcessPeerConnected
	mov r4, r0
	mov r0, r6
	mov r1, r5
	bl GpiCheckTimedOutPeerOperations
_02307DB4:
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end GpiProcessPeer

	arm_func_start GpiDestroyPeer
GpiDestroyPeer: ; 0x02307DBC
	stmdb sp!, {r4, lr}
	mov r4, r1
	ldr r0, [r4, #0x1c]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x1c]
	ldr r0, [r4, #0x2c]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x2c]
	ldr r0, [r4, #0x3c]
	cmp r0, #0
	beq _02307DFC
	bl ArrayFree_Gsi
	mov r0, #0
	str r0, [r4, #0x3c]
_02307DFC:
	mov r0, r4
	bl gsifree
	ldmia sp!, {r4, pc}
	arm_func_end GpiDestroyPeer

	arm_func_start GpiRemovePeer
GpiRemovePeer: ; 0x02307E08
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, r0
	movs r4, r1
	ldr r1, [r5]
	ldrne r2, [r1, #0x5d4]
	cmpne r2, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r2, r4
	ldreq r0, [r4, #0x4c]
	streq r0, [r1, #0x5d4]
	beq _02307E60
	ldr r0, [r2, #0x4c]
	cmp r0, r4
	beq _02307E58
_02307E40:
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r2, r0
	ldr r0, [r0, #0x4c]
	cmp r0, r4
	bne _02307E40
_02307E58:
	ldr r0, [r4, #0x4c]
	str r0, [r2, #0x4c]
_02307E60:
	ldr r0, [r4, #0x3c]
	bl ArrayLength
	cmp r0, #0
	beq _02307EC4
	mov r6, #0
	mov r7, r6
_02307E78:
	ldr r0, [r4, #0x3c]
	mov r1, r7
	bl ArrayNth_Gsi
	ldr r2, [r0, #0x10]
	cmp r2, #0x64
	bge _02307EA8
	ldr ip, [r0]
	ldr r3, [r0, #0x14]
	ldr r1, [r4, #0x10]
	mov r0, r5
	add r3, ip, r3
	bl GpiSendServerBuddyMessage
_02307EA8:
	ldr r0, [r4, #0x3c]
	mov r1, r6
	bl ArrayDeleteAt_Gsi
	ldr r0, [r4, #0x3c]
	bl ArrayLength
	cmp r0, #0
	bne _02307E78
_02307EC4:
	mov r0, r5
	mov r1, r4
	bl GpiDestroyPeer
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GpiRemovePeer

	arm_func_start GpiProcessPeers
GpiProcessPeers: ; 0x02307ED4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r0
	ldr r5, [r4]
	bl GsUdpEngineThink
	ldr r7, [r5, #0x5d4]
	cmp r7, #0
	beq _02307F58
	mov r5, #0
_02307EF4:
	ldr r0, [r7]
	ldr r6, [r7, #0x4c]
	cmp r0, #0x6a
	mov r0, r4
	mov r1, r7
	bne _02307F14
	bl GpiRemovePeer
	b _02307F4C
_02307F14:
	bl GpiProcessPeer
	ldr r1, [r7]
	cmp r1, #0x6a
	beq _02307F40
	cmp r0, #0
	bne _02307F40
	mov r0, r5
	bl time_gsi
	ldr r1, [r7, #0x14]
	cmp r0, r1
	ble _02307F4C
_02307F40:
	mov r0, r4
	mov r1, r7
	bl GpiRemovePeer
_02307F4C:
	mov r7, r6
	cmp r6, #0
	bne _02307EF4
_02307F58:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GpiProcessPeers

	arm_func_start GpiGetPeerByProfile
GpiGetPeerByProfile: ; 0x02307F60
	ldr r0, [r0]
	ldr r0, [r0, #0x5d4]
	cmp r0, #0
	beq _02307F88
_02307F70:
	ldr r2, [r0, #0x10]
	cmp r2, r1
	bxeq lr
	ldr r0, [r0, #0x4c]
	cmp r0, #0
	bne _02307F70
_02307F88:
	mov r0, #0
	bx lr
	arm_func_end GpiGetPeerByProfile

	arm_func_start GpiGetPeerByAddr
GpiGetPeerByAddr: ; 0x02307F90
	ldr r0, [r0]
	cmp r1, #0
	cmpeq r2, #0
	moveq r0, #0
	bxeq lr
	ldr r0, [r0, #0x5d4]
	cmp r0, #0
	beq _02307FD0
_02307FB0:
	ldr r3, [r0, #8]
	cmp r3, r1
	ldreqh r3, [r0, #0xc]
	cmpeq r3, r2
	bxeq lr
	ldr r0, [r0, #0x4c]
	cmp r0, #0
	bne _02307FB0
_02307FD0:
	mov r0, #0
	bx lr
	arm_func_end GpiGetPeerByAddr

	arm_func_start gpiFreeMessage
gpiFreeMessage: ; 0x02307FD8
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4]
	bl gsifree
	mov r0, #0
	str r0, [r4]
	ldmia sp!, {r4, pc}
	arm_func_end gpiFreeMessage

	arm_func_start GpiAddPeer
GpiAddPeer: ; 0x02307FF4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r5, [r0]
	mov r0, #0x50
	mov r7, r1
	mov r6, r2
	bl gsimalloc
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r1, #0
	mov r2, #0x50
	bl memset
	mov r0, #0x64
	stmia r4, {r0, r6}
	mov r0, #0
	str r7, [r4, #0x10]
	bl time_gsi
	add r0, r0, #0x710
	add r0, r0, #0x2000
	str r0, [r4, #0x14]
	ldr r0, [r5, #0x5d4]
	ldr r2, _0230807C ; =gpiFreeMessage
	str r0, [r4, #0x4c]
	mov r0, #0x18
	mov r1, #0
	bl ArrayNew_Gsi
	str r0, [r4, #0x3c]
	str r4, [r5, #0x5d4]
	mov r1, #0
	str r1, [r4, #0x44]
	str r1, [r4, #0x48]
	mov r0, r4
	str r1, [r4, #0x40]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0230807C: .word gpiFreeMessage
	arm_func_end GpiAddPeer

	arm_func_start GpiPeerGetSig
GpiPeerGetSig: ; 0x02308080
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x10
	mov r2, #0
	str r2, [sp]
	mov r4, r1
	str r2, [sp, #4]
	add r3, sp, #0xc
	mov r1, #2
	mov r5, r0
	str r2, [sp, #8]
	bl GpiAddOperation
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r0, [sp, #0xc]
	ldr r1, [r4, #0x10]
	ldr r2, [r0, #0x18]
	mov r0, r5
	bl GpiSendGetInfo
	cmp r0, #0
	moveq r0, #0x65
	streq r0, [r4]
	moveq r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GpiPeerGetSig

	arm_func_start GpiPeerStartConnect
GpiPeerStartConnect: ; 0x023080E4
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	mov r5, r1
	ldr r1, [r5, #0x10]
	mov r6, r0
	add r2, sp, #4
	ldr r4, [r6]
	bl GpiGetProfile
	cmp r0, #0
	bne _02308124
	ldr r1, _023081D8 ; =ov00_0231B798
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #8
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_02308124:
	ldr r0, [sp, #4]
	ldr r0, [r0, #0xc]
	cmp r0, #0
	beq _023081C4
	ldrh r1, [r0, #0x20]
	ldr r0, [r0, #0x1c]
	add r2, sp, #0
	bl GsUdpEngineGetPeerState
	ldr r0, [sp]
	cmp r0, #1
	cmpeq r0, #0
	beq _023081A4
	ldr r0, [sp, #4]
	ldr r3, _023081DC ; =0x00002710
	ldr r0, [r0, #0xc]
	add r2, r4, #0x220
	ldrh r1, [r0, #0x20]
	ldr r0, [r0, #0x1c]
	bl GsUdpEngineStartTalkingToPeer
	cmp r0, #5
	beq _023081A4
	ldr r2, _023081E0 ; =ov00_0231B84C
	mov r0, r6
	mov r1, #5
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #0
	bl GpiCallErrorCallback
	add sp, sp, #8
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_023081A4:
	ldr r0, [sp, #4]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x1c]
	str r0, [r5, #8]
	ldr r0, [sp, #4]
	ldr r0, [r0, #0xc]
	ldrh r0, [r0, #0x20]
	strh r0, [r5, #0xc]
_023081C4:
	mov r0, #0x67
	str r0, [r5]
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_023081D8: .word ov00_0231B798
_023081DC: .word 0x00002710
_023081E0: .word ov00_0231B84C
	arm_func_end GpiPeerStartConnect

	arm_func_start GpiPeerAddMessage
GpiPeerAddMessage: ; 0x023081E4
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x18
	movs r4, r1
	mov r8, r0
	mov r7, r2
	mov r6, r3
	addeq sp, sp, #0x18
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	cmp r6, #0
	addeq sp, sp, #0x18
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	mov r0, r6
	bl strlen
	mov r5, r0
	add r1, sp, #0
	mov r3, #0
	str r3, [r1, #0x10]
	ldr r2, _02308340 ; =ov00_0231B884
	mov r0, r8
	str r3, [r1]
	str r3, [r1, #4]
	str r3, [r1, #8]
	str r3, [r1, #0xc]
	str r3, [r1, #0x14]
	str r7, [sp, #0x10]
	bl gpiAppendStringToBuffer
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	add r1, sp, #0
	mov r0, r8
	mov r2, r7
	bl gpiAppendIntToBuffer
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r2, _02308344 ; =ov00_0231B888
	add r1, sp, #0
	mov r0, r8
	bl gpiAppendStringToBuffer
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	add r1, sp, #0
	mov r0, r8
	mov r2, r5
	bl gpiAppendIntToBuffer
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r2, _02308348 ; =ov00_0231B890
	add r1, sp, #0
	mov r0, r8
	bl gpiAppendStringToBuffer
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr ip, [sp, #8]
	add r1, sp, #0
	mov r0, r8
	mov r2, r6
	mov r3, r5
	str ip, [sp, #0x14]
	bl GpiAppendStringToBufferLen
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	add r1, sp, #0
	mov r0, r8
	mov r2, #0
	bl GpiAppendCharToBuffer
	cmp r0, #0
	addne sp, sp, #0x18
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r0, [r4, #0x3c]
	add r1, sp, #0
	bl ArrayAppend_Gsi
	mov r0, #0
	bl time_gsi
	add r0, r0, #0x710
	add r0, r0, #0x2000
	str r0, [r4, #0x14]
	mov r0, #0
	add sp, sp, #0x18
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02308340: .word ov00_0231B884
_02308344: .word ov00_0231B888
_02308348: .word ov00_0231B890
	arm_func_end GpiPeerAddMessage

	arm_func_start GpiPeerStartTransferMessage
GpiPeerStartTransferMessage: ; 0x0230834C
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x48
	mov r4, r1
	cmp r3, #0
	mov r5, r0
	addeq sp, sp, #0x48
	ldr lr, [r3]
	ldmib r3, {r1, ip}
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, pc}
	str r1, [sp]
	ldr r1, _023083A4 ; =ov00_0231B898
	add r0, sp, #8
	mov r3, lr
	str ip, [sp, #4]
	bl OS_SPrintf
	add r2, sp, #8
	mov r0, r5
	mov r1, r4
	bl gpiSendOrBufferString
	add sp, sp, #0x48
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_023083A4: .word ov00_0231B898
	arm_func_end GpiPeerStartTransferMessage

	arm_func_start GpiPeerFinishTransferMessage
GpiPeerFinishTransferMessage: ; 0x023083A8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x20
	movs r6, r1
	mov r7, r0
	mov r5, r2
	mov r4, r3
	addeq sp, sp, #0x20
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mvn r0, #0
	cmp r5, #0
	ldreq r5, _02308474 ; =ov00_0231B8AC
	cmp r4, r0
	bne _023083EC
	mov r0, r5
	bl strlen
	mov r4, r0
_023083EC:
	ldr r1, _02308478 ; =ov00_0231B8B0
	add r0, sp, #0
	mov r2, r4
	bl OS_SPrintf
	add r2, sp, #0
	mov r0, r7
	mov r1, r6
	bl gpiSendOrBufferString
	cmp r0, #0
	addne sp, sp, #0x20
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, r7
	mov r1, r6
	mov r2, r5
	mov r3, r4
	bl GpiSendOrBufferStringLenToPeer
	cmp r0, #0
	addne sp, sp, #0x20
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, r7
	mov r1, r6
	mov r2, #0
	bl GpiSendOrBufferChar
	cmp r0, #0
	addne sp, sp, #0x20
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, #0
	bl time_gsi
	add r0, r0, #0x710
	add r0, r0, #0x2000
	str r0, [r6, #0x14]
	mov r0, #0
	add sp, sp, #0x20
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02308474: .word ov00_0231B8AC
_02308478: .word ov00_0231B8B0
	arm_func_end GpiPeerFinishTransferMessage

	arm_func_start GpiPeerLeftCallback
GpiPeerLeftCallback: ; 0x0230847C
	stmdb sp!, {r3, lr}
	mov ip, r0
	mov r2, r1
	mov r0, r3
	mov r1, ip
	bl GpiGetPeerByAddr
	cmp r0, #0
	movne r1, #0x6a
	strne r1, [r0]
	ldmia sp!, {r3, pc}
	arm_func_end GpiPeerLeftCallback

	arm_func_start GpiPeerMessageCallback
GpiPeerMessageCallback: ; 0x023084A4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	ldr r4, [sp, #0x24]
	mov r7, r0
	mov r6, r1
	mov sl, r2
	mov r0, r4
	mov r1, r7
	mov r2, r6
	mov sb, r3
	bl GpiGetPeerByAddr
	movs r5, r0
	bne _023084FC
	mov r0, r4
	mvn r1, #0
	mov r2, #0
	bl GpiAddPeer
	movs r5, r0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	mov r0, #0x68
	str r0, [r5]
	str r7, [r5, #8]
	strh r6, [r5, #0xc]
_023084FC:
	ldr r7, [r5, #0x24]
	ldr r8, [r5, #0x20]
	ldr r6, [r5, #0x1c]
	sub r0, r8, r7
	cmp sb, r0
	ble _02308564
	cmp sb, #0x800
	movlt r0, #0x800
	movge r0, sb
	add r8, r7, r0
	mov r0, r6
	add r1, r8, #1
	bl gsirealloc
	cmp r0, #0
	bne _02308560
	mov r0, r6
	bl gsifree
	ldr r1, _02308598 ; =ov00_0231B838
	mov r0, r4
	bl gpiSetErrorString
	mov r0, r4
	mov r1, #1
	mov r2, #0
	bl GpiCallErrorCallback
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_02308560:
	mov r6, r0
_02308564:
	mov r1, sl
	mov r2, sb
	add r0, r6, r7
	bl memcpy
	str r6, [r5, #0x1c]
	ldr r0, [r5, #0x24]
	mov r1, #0
	add r0, r0, sb
	str r0, [r5, #0x24]
	str r8, [r5, #0x20]
	ldr r0, [r5, #0x24]
	strb r1, [r6, r0]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_02308598: .word ov00_0231B838
	arm_func_end GpiPeerMessageCallback

	arm_func_start GpiPeerAcceptedCallback
GpiPeerAcceptedCallback: ; 0x0230859C
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r2, r1
	mov r1, r4
	ldr r0, [sp, #8]
	mov r4, r3
	bl GpiGetPeerByAddr
	cmp r0, #0
	cmpne r4, #0
	movne r1, #0x6a
	strne r1, [r0]
	ldmia sp!, {r4, pc}
	arm_func_end GpiPeerAcceptedCallback

	arm_func_start GpiPeerPingReplyCallback
GpiPeerPingReplyCallback: ; 0x023085CC
	bx lr
	arm_func_end GpiPeerPingReplyCallback

	arm_func_start GpiPeerAddOp
GpiPeerAddOp: ; 0x023085D0
	cmp r0, #0
	cmpne r1, #0
	bxeq lr
	ldr r2, [r0, #0x40]
	cmp r2, #0
	bne _023085F8
	str r1, [r0, #0x44]
	str r1, [r0, #0x48]
	str r1, [r0, #0x40]
	bx lr
_023085F8:
	ldr r3, [r0, #0x48]
	ldr r2, [r0, #0x44]
	cmp r2, r3
	streq r1, [r2, #0xc]
	streq r1, [r0, #0x48]
	strne r1, [r3, #0xc]
	strne r1, [r0, #0x48]
	bx lr
	arm_func_end GpiPeerAddOp

	arm_func_start GpiPeerRemoveOp
GpiPeerRemoveOp: ; 0x02308618
	stmdb sp!, {r3, lr}
	cmp r0, #0
	cmpne r1, #0
	ldmeqia sp!, {r3, pc}
	ldr r2, [r0, #0x40]
	cmp r2, #0
	ldmeqia sp!, {r3, pc}
	ldr r3, [r0, #0x44]
	ldr r2, [r0, #0x48]
	cmp r3, r2
	cmpeq r3, r1
	bne _0230865C
	ldr r2, [r1, #0xc]
	str r2, [r0, #0x48]
	str r2, [r0, #0x44]
	str r2, [r0, #0x40]
	b _023086A0
_0230865C:
	cmp r3, r1
	bne _02308674
	ldr r2, [r3, #0xc]
	str r2, [r0, #0x44]
	str r2, [r0, #0x40]
	b _023086A0
_02308674:
	ldr r0, [r3, #0xc]
	cmp r0, r1
	beq _02308698
_02308680:
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	mov r3, r0
	ldr r0, [r0, #0xc]
	cmp r0, r1
	bne _02308680
_02308698:
	ldr r0, [r1, #0xc]
	str r0, [r3, #0xc]
_023086A0:
	mov r0, r1
	bl gsifree
	ldmia sp!, {r3, pc}
	arm_func_end GpiPeerRemoveOp

	arm_func_start gpiProfilesTableHash
gpiProfilesTableHash: ; 0x023086AC
	stmdb sp!, {r3, lr}
	ldr r0, [r0]
	bl _s32_div_f
	mov r0, r1
	ldmia sp!, {r3, pc}
	arm_func_end gpiProfilesTableHash

	arm_func_start gpiProfilesTableCompare
gpiProfilesTableCompare: ; 0x023086C0
	ldr r2, [r0]
	ldr r0, [r1]
	sub r0, r2, r0
	bx lr
	arm_func_end gpiProfilesTableCompare

	arm_func_start GpiProfilesTableFree
GpiProfilesTableFree: ; 0x023086D0
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #8]
	cmp r0, #0
	beq _02308720
	ldr r0, [r0, #8]
	bl gsifree
	ldr r0, [r4, #8]
	mov r1, #0
	str r1, [r0, #8]
	ldr r0, [r4, #8]
	ldr r0, [r0, #0xc]
	bl gsifree
	ldr r0, [r4, #8]
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r0, [r4, #8]
	bl gsifree
	mov r0, #0
	str r0, [r4, #8]
_02308720:
	ldr r0, [r4, #0xc]
	cmp r0, #0
	beq _023087B8
	ldr r0, [r0, #8]
	bl gsifree
	ldr r0, [r4, #0xc]
	mov r1, #0
	str r1, [r0, #8]
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0xc]
	bl gsifree
	ldr r0, [r4, #0xc]
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x10]
	bl gsifree
	ldr r0, [r4, #0xc]
	mov r1, #0
	str r1, [r0, #0x10]
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x14]
	bl gsifree
	ldr r0, [r4, #0xc]
	mov r1, #0
	str r1, [r0, #0x14]
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x38]
	cmp r0, #0
	beq _023087A8
	bl ArrayFree_Gsi
	ldr r0, [r4, #0xc]
	mov r1, #0
	str r1, [r0, #0x38]
_023087A8:
	ldr r0, [r4, #0xc]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0xc]
_023087B8:
	mov r0, r4
	bl GpiFreeInfoCache
	ldr r0, [r4, #0x14]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x14]
	ldr r0, [r4, #0x1c]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x1c]
	ldmia sp!, {r4, pc}
	arm_func_end GpiProfilesTableFree

	arm_func_start GpiInitProfiles
GpiInitProfiles: ; 0x023087E4
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r4, [r0]
	mov r0, #0
	str r0, [r4, #0x5d0]
	str r0, [r4, #0x5cc]
	ldr ip, _02308830 ; =GpiProfilesTableFree
	ldr r2, _02308834 ; =gpiProfilesTableHash
	ldr r3, _02308838 ; =gpiProfilesTableCompare
	mov r0, #0x20
	mov r1, #4
	str ip, [sp]
	bl TableNew
	str r0, [r4, #0x5c8]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_02308830: .word GpiProfilesTableFree
_02308834: .word gpiProfilesTableHash
_02308838: .word gpiProfilesTableCompare
	arm_func_end GpiInitProfiles

	arm_func_start gpiProcessNewProfile
gpiProcessNewProfile: ; 0x0230883C
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x20
	mov r6, r2
	mov r4, r1
	mov r1, r6
	mov r2, #1
	mov r5, r0
	bl GpiCheckForError
	cmp r0, #0
	addne sp, sp, #0x20
	movne r0, #4
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r1, _0230898C ; =ov00_0231B8C0
	mov r0, r6
	mov r2, #5
	bl strncmp
	cmp r0, #0
	beq _023088B0
	ldr r2, _02308990 ; =ov00_0231B8C8
	mov r0, r5
	mov r1, #1
	bl GpiSetError
	mov r0, r5
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x20
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_023088B0:
	ldr r1, _02308994 ; =ov00_0231B8F8
	add r2, sp, #0x10
	mov r0, r6
	mov r3, #0x10
	bl GpiValueForKey
	cmp r0, #0
	bne _023088F8
	ldr r2, _02308990 ; =ov00_0231B8C8
	mov r0, r5
	mov r1, #1
	bl GpiSetError
	mov r0, r5
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x20
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_023088F8:
	add r0, sp, #0x10
	bl atoi
	ldr r2, [r4, #0xc]
	ldr r1, [r4, #0x10]
	mov r6, r0
	str r2, [sp, #8]
	str r1, [sp, #0xc]
	cmp r2, #0
	beq _02308974
	mov r0, #8
	bl gsimalloc
	movs r3, r0
	bne _02308944
	ldr r1, _02308998 ; =ov00_0231B904
	mov r0, r5
	bl gpiSetErrorString
	add sp, sp, #0x20
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_02308944:
	str r6, [r3, #4]
	mov r2, #0
	str r2, [r3]
	str r4, [sp]
	add r1, sp, #8
	str r2, [sp, #4]
	mov r0, r5
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x20
	ldmneia sp!, {r4, r5, r6, pc}
_02308974:
	mov r0, r5
	mov r1, r4
	bl GpiRemoveOperation
	mov r0, #0
	add sp, sp, #0x20
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0230898C: .word ov00_0231B8C0
_02308990: .word ov00_0231B8C8
_02308994: .word ov00_0231B8F8
_02308998: .word ov00_0231B904
	arm_func_end gpiProcessNewProfile

	arm_func_start GpiProfileListAdd
GpiProfileListAdd: ; 0x0230899C
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x24
	mov r6, r0
	mov r5, r1
	cmp r5, #0
	ldr r4, [r6]
	addle sp, sp, #0x24
	movle r0, #0
	ldmleia sp!, {r3, r4, r5, r6, pc}
	add r2, sp, #0
	bl GpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	addne sp, sp, #0x24
	ldmneia sp!, {r3, r4, r5, r6, pc}
	add r3, sp, #4
	mov r0, #0
	mov r2, r3
	mov r1, r0
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2, {r0, r1}
	str r5, [sp, #4]
	str r0, [sp, #8]
	str r0, [sp, #0x14]
	str r0, [sp, #0x18]
	str r0, [sp, #0x20]
	str r0, [sp, #0x1c]
	ldr r0, [r4, #0x5c8]
	mov r1, r3
	bl TableEnter_Gsi
	ldr r0, [r4, #0x5cc]
	add r2, sp, #0
	add r3, r0, #1
	mov r0, r6
	mov r1, r5
	str r3, [r4, #0x5cc]
	bl GpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	moveq r0, #0
	add sp, sp, #0x24
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end GpiProfileListAdd

	arm_func_start GpiGetProfile
GpiGetProfile: ; 0x02308A4C
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x20
	ldr r0, [r0]
	mov r4, r2
	str r1, [sp]
	ldr r0, [r0, #0x5c8]
	add r1, sp, #0
	bl TableLookup_Gsi
	cmp r4, #0
	strne r0, [r4]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	add sp, sp, #0x20
	ldmia sp!, {r4, pc}
	arm_func_end GpiGetProfile

	arm_func_start GpiProcessDeleteProfle
GpiProcessDeleteProfle: ; 0x02308A88
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	mov r7, r2
	mov r5, r0
	mov r4, r1
	mov r1, r7
	mov r2, #1
	ldr r6, [r5]
	bl GpiCheckForError
	cmp r0, #0
	addne sp, sp, #0x10
	movne r0, #4
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, _02308B8C ; =ov00_0231B914
	mov r0, r7
	mov r2, #5
	bl strncmp
	cmp r0, #0
	beq _02308B00
	ldr r2, _02308B90 ; =ov00_0231B8C8
	mov r0, r5
	mov r1, #1
	bl GpiSetError
	mov r0, r5
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0x10
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02308B00:
	ldr r1, [r4, #0xc]
	ldr r0, [r4, #0x10]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	cmp r1, #0
	beq _02308B74
	mov r0, #8
	bl gsimalloc
	movs r3, r0
	bne _02308B40
	ldr r1, _02308B94 ; =ov00_0231B904
	mov r0, r5
	bl gpiSetErrorString
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02308B40:
	ldr r0, [r6, #0x1a0]
	mov r2, #0
	str r0, [r3, #4]
	str r2, [r3]
	str r4, [sp]
	add r1, sp, #8
	str r2, [sp, #4]
	mov r0, r5
	ldmia r1, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
_02308B74:
	mov r0, r5
	mov r1, r4
	bl GpiRemoveOperation
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02308B8C: .word ov00_0231B914
_02308B90: .word ov00_0231B8C8
_02308B94: .word ov00_0231B904
	arm_func_end GpiProcessDeleteProfle

	arm_func_start GpiRemoveProfileByID
GpiRemoveProfileByID: ; 0x02308B98
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	add r2, sp, #0
	ldr r4, [r0]
	bl GpiGetProfile
	cmp r0, #0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, pc}
	ldr r0, [r4, #0x5c8]
	ldr r1, [sp]
	bl TableRemove_Gsi
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	arm_func_end GpiRemoveProfileByID

	arm_func_start GpiRemoveProfile
GpiRemoveProfile: ; 0x02308BCC
	ldr r0, [r0]
	ldr ip, _02308BDC ; =TableRemove_Gsi
	ldr r0, [r0, #0x5c8]
	bx ip
	.align 2, 0
_02308BDC: .word TableRemove_Gsi
	arm_func_end GpiRemoveProfile

	arm_func_start GpiCheckProfileForUser
GpiCheckProfileForUser: ; 0x02308BE0
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	ldr r4, [r6, #0x10]
	mov r5, r2
	cmp r4, #0
	beq _02308C38
	ldr r0, [r5]
	ldr r1, [r4]
	bl strcmp
	cmp r0, #0
	bne _02308C38
	ldr r0, [r5, #4]
	ldr r1, [r4, #8]
	bl strcmp
	cmp r0, #0
	bne _02308C38
	ldr r1, [r5, #8]
	mov r0, #1
	str r6, [r1]
	str r0, [r5, #0xc]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_02308C38:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end GpiCheckProfileForUser

	arm_func_start gpiFindProfileByUser
gpiFindProfileByUser: ; 0x02308C40
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	str r1, [sp]
	mov ip, #0
	str r2, [sp, #4]
	mov r4, r3
	ldr r1, _02308C88 ; =GpiCheckProfileForUser
	add r2, sp, #0
	str ip, [sp, #0xc]
	str r4, [sp, #8]
	bl GpiProfileMap
	ldr r0, [sp, #0xc]
	cmp r0, #0
	moveq r0, #0
	streq r0, [r4]
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_02308C88: .word GpiCheckProfileForUser
	arm_func_end gpiFindProfileByUser

	arm_func_start gpiProfileMapCallback
gpiProfileMapCallback: ; 0x02308C8C
	stmdb sp!, {r3, lr}
	mov ip, r0
	ldr r2, [r1, #8]
	ldmia r1, {r0, r3}
	mov r1, ip
	blx r3
	ldmia sp!, {r3, pc}
	arm_func_end gpiProfileMapCallback

	arm_func_start GpiProfileMap
GpiProfileMap: ; 0x02308CA8
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	ldr r3, [r0]
	str r1, [sp, #4]
	str r2, [sp, #8]
	str r0, [sp]
	ldr r0, [r3, #0x5c8]
	ldr r1, _02308CE4 ; =gpiProfileMapCallback
	add r2, sp, #0
	bl TableMapSafe2_Gsi
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	add sp, sp, #0xc
	ldmia sp!, {pc}
	.align 2, 0
_02308CE4: .word gpiProfileMapCallback
	arm_func_end GpiProfileMap

	arm_func_start GpiCheckForBuddy
GpiCheckForBuddy: ; 0x02308CE8
	ldr r0, [r1, #8]
	cmp r0, #0
	beq _02308D0C
	ldr r3, [r2]
	ldr r0, [r0]
	cmp r3, r0
	streq r1, [r2, #4]
	moveq r0, #0
	bxeq lr
_02308D0C:
	ldr r0, [r1, #0xc]
	cmp r0, #0
	beq _02308D30
	ldr r3, [r2]
	ldr r0, [r0]
	cmp r3, r0
	streq r1, [r2, #4]
	moveq r0, #0
	bxeq lr
_02308D30:
	mov r0, #1
	bx lr
	arm_func_end GpiCheckForBuddy

	arm_func_start gpiFindBuddy
gpiFindBuddy: ; 0x02308D38
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	str r1, [sp]
	mov r3, #0
	ldr r1, _02308D64 ; =GpiCheckForBuddy
	add r2, sp, #0
	str r3, [sp, #4]
	bl GpiProfileMap
	ldr r0, [sp, #4]
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_02308D64: .word GpiCheckForBuddy
	arm_func_end gpiFindBuddy

	arm_func_start GpiRemoveBuddyStatus
GpiRemoveBuddyStatus: ; 0x02308D68
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0xc]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0xc]
	ldr r0, [r4, #8]
	bl gsifree
	mov r1, #0
	mov r0, r4
	str r1, [r4, #8]
	bl gsifree
	ldmia sp!, {r4, pc}
	arm_func_end GpiRemoveBuddyStatus

	arm_func_start GpiRemoveBuddyStatusInfo
GpiRemoveBuddyStatusInfo: ; 0x02308D9C
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #8]
	bl gsifree
	mov r0, #0
	str r0, [r4, #8]
	ldr r0, [r4, #0xc]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0xc]
	ldr r0, [r4, #0x10]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x10]
	ldr r0, [r4, #0x14]
	bl gsifree
	mov r0, #0
	str r0, [r4, #0x14]
	ldr r0, [r4, #0x38]
	bl ArrayFree_Gsi
	mov r1, #0
	mov r0, r4
	str r1, [r4, #0x38]
	bl gsifree
	ldmia sp!, {r4, pc}
	arm_func_end GpiRemoveBuddyStatusInfo

	arm_func_start GpiCanFreeProfile
GpiCanFreeProfile: ; 0x02308E00
	cmp r0, #0
	beq _02308E38
	ldr r1, [r0, #0x10]
	cmp r1, #0
	ldreq r1, [r0, #8]
	cmpeq r1, #0
	ldreq r1, [r0, #0xc]
	cmpeq r1, #0
	ldreq r1, [r0, #0x1c]
	cmpeq r1, #0
	ldreq r0, [r0, #0x14]
	cmpeq r0, #0
	moveq r0, #1
	bxeq lr
_02308E38:
	mov r0, #0
	bx lr
	arm_func_end GpiCanFreeProfile

	arm_func_start GpiStartProfileSearch
GpiStartProfileSearch: ; 0x02308E40
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	mov r5, r1
	ldr r4, [r5, #4]
	mov r1, #0x1000
	mov r6, r0
	add r0, r1, #1
	str r1, [r4, #0xc]
	bl gsimalloc
	str r0, [r4, #8]
	cmp r0, #0
	bne _02308E88
	ldr r1, _02309000 ; =ov00_0231B95C
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #8
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_02308E88:
	mov r0, #2
	mov r1, #1
	mov r2, #0
	bl SocketCreate
	mvn r1, #0
	str r0, [r4, #4]
	cmp r0, r1
	bne _02308ED4
	ldr r2, _02309004 ; =ov00_0231B96C
	mov r0, r6
	mov r1, #5
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #8
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_02308ED4:
	mov r1, #0
	bl SetSockBlocking
	cmp r0, #0
	bne _02308F10
	ldr r2, _02309008 ; =ov00_0231B994
	mov r0, r6
	mov r1, #5
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #8
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_02308F10:
	ldr r0, _0230900C ; =ov00_0231B91C
	bl SOC_GetHostByName
	cmp r0, #0
	bne _02308F4C
	ldr r2, _02309010 ; =ov00_0231B9C8
	mov r0, r6
	mov r1, #5
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #8
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_02308F4C:
	add r1, sp, #0
	mov r3, #0
	str r3, [r1]
	mov r2, #2
	str r3, [r1, #4]
	strb r2, [sp, #1]
	ldr r2, [r0, #0xc]
	ldr r0, _02309014 ; =0x0000CD74
	ldr r3, [r2]
	mov r2, #8
	ldr r3, [r3]
	str r3, [sp, #4]
	strh r0, [sp, #2]
	ldr r0, [r4, #4]
	bl SocketConnect
	mvn r1, #0
	cmp r0, r1
	bne _02308FE4
	ldr r0, [r4, #4]
	bl GOAGetLastError
	mvn r2, #5
	cmp r0, r2
	subne r1, r2, #0x14
	cmpne r0, r1
	subne r1, r2, #0x46
	cmpne r0, r1
	beq _02308FE4
	ldr r2, _02309018 ; =ov00_0231B9F8
	mov r0, r6
	mov r1, #5
	bl GpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #8
	mov r0, #3
	ldmia sp!, {r4, r5, r6, pc}
_02308FE4:
	mov r0, #1
	str r0, [r5, #0x14]
	bl current_time_gsi
	str r0, [r4, #0x148]
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02309000: .word ov00_0231B95C
_02309004: .word ov00_0231B96C
_02309008: .word ov00_0231B994
_0230900C: .word ov00_0231B91C
_02309010: .word ov00_0231B9C8
_02309014: .word 0x0000CD74
_02309018: .word ov00_0231B9F8
	arm_func_end GpiStartProfileSearch

	arm_func_start GpiInitSearchData
GpiInitSearchData: ; 0x0230901C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r0, #0x154
	mov r6, r1
	mov r5, r2
	bl gsimalloc
	movs r4, r0
	bne _02309050
	ldr r1, _023090C8 ; =ov00_0231B95C
	mov r0, r7
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_02309050:
	mov r1, #0
	mov r2, #0x154
	bl memset
	str r5, [r4]
	mvn r0, #0
	str r0, [r4, #4]
	mov r0, #0
	str r0, [r4, #8]
	str r0, [r4, #0x10]
	str r0, [r4, #0x14]
	str r0, [r4, #0xc]
	str r0, [r4, #0x20]
	mov r1, #0x1000
	str r0, [r4, #0x24]
	add r0, r1, #1
	str r1, [r4, #0x1c]
	bl gsimalloc
	str r0, [r4, #0x18]
	cmp r0, #0
	bne _023090B4
	ldr r1, _023090C8 ; =ov00_0231B95C
	mov r0, r7
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_023090B4:
	mov r0, #0
	str r0, [r4, #0x140]
	str r0, [r4, #0x144]
	str r4, [r6]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_023090C8: .word ov00_0231B95C
	arm_func_end GpiInitSearchData

	arm_func_start GpiStartSearch
GpiStartSearch: ; 0x023090CC
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x10
	mov r5, r0
	ldr r4, [r5]
	ldr ip, [sp, #0x20]
	ldr lr, [r4, #0x238]
	add lr, lr, #1
	str lr, [r4, #0x238]
	stmia sp, {r2, r3}
	mov r2, r1
	add r3, sp, #0xc
	mov r1, #3
	str ip, [sp, #8]
	bl GpiAddOperation
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, [sp, #0xc]
	mov r0, r5
	bl GpiStartProfileSearch
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, [sp, #0xc]
	ldr r0, [r1, #8]
	cmp r0, #0
	beq _02309150
	ldr r1, [r1, #0x18]
	mov r0, r5
	bl GpiProcess
	cmp r0, #0
	addne sp, sp, #0x10
	ldmneia sp!, {r3, r4, r5, pc}
_02309150:
	mov r0, #0
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GpiStartSearch

	arm_func_start GpiProfileSearch
GpiProfileSearch: ; 0x0230915C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #8
	movs r8, r1
	mov sb, r0
	ldrnesb r0, [r8]
	mov r7, r2
	mov r6, r3
	ldr r5, [sp, #0x28]
	ldr r4, [sp, #0x2c]
	cmpne r0, #0
	bne _023091EC
	cmp r6, #0
	ldrnesb r0, [r6]
	cmpne r0, #0
	bne _023091EC
	cmp r5, #0
	ldrnesb r0, [r5]
	cmpne r0, #0
	bne _023091EC
	cmp r4, #0
	ldrnesb r0, [r4]
	cmpne r0, #0
	bne _023091EC
	ldr r0, [sp, #0x30]
	cmp r0, #0
	bne _023091EC
	cmp r7, #0
	ldrnesb r0, [r7]
	cmpne r0, #0
	bne _023091EC
	ldr r1, _02309344 ; =ov00_0231BA20
	mov r0, sb
	bl gpiSetErrorString
	add sp, sp, #8
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_023091EC:
	add r1, sp, #4
	mov r0, sb
	mov r2, #1
	bl GpiInitSearchData
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	cmp r8, #0
	bne _02309220
	ldr r0, [sp, #4]
	mov r1, #0
	strb r1, [r0, #0x28]
	b _02309234
_02309220:
	ldr r0, [sp, #4]
	mov r1, r8
	add r0, r0, #0x28
	mov r2, #0x1f
	bl strzcpy_gsi
_02309234:
	cmp r7, #0
	bne _0230924C
	ldr r0, [sp, #4]
	mov r1, #0
	strb r1, [r0, #0x47]
	b _02309260
_0230924C:
	ldr r0, [sp, #4]
	mov r1, r7
	add r0, r0, #0x47
	mov r2, #0x15
	bl strzcpy_gsi
_02309260:
	cmp r6, #0
	bne _02309278
	ldr r0, [sp, #4]
	mov r1, #0
	strb r1, [r0, #0x5c]
	b _0230928C
_02309278:
	ldr r0, [sp, #4]
	mov r1, r6
	add r0, r0, #0x5c
	mov r2, #0x33
	bl strzcpy_gsi
_0230928C:
	ldr r0, [sp, #4]
	add r0, r0, #0x5c
	bl _strlwr
	cmp r5, #0
	bne _023092B0
	ldr r0, [sp, #4]
	mov r1, #0
	strb r1, [r0, #0x8f]
	b _023092C4
_023092B0:
	ldr r0, [sp, #4]
	mov r1, r5
	add r0, r0, #0x8f
	mov r2, #0x1f
	bl strzcpy_gsi
_023092C4:
	cmp r4, #0
	bne _023092DC
	ldr r0, [sp, #4]
	mov r1, #0
	strb r1, [r0, #0xae]
	b _023092F0
_023092DC:
	ldr r0, [sp, #4]
	mov r1, r4
	add r0, r0, #0xae
	mov r2, #0x1f
	bl strzcpy_gsi
_023092F0:
	ldr r0, [sp, #0x34]
	ldr r2, [sp, #0x30]
	ldr r1, [sp, #4]
	cmp r0, #0
	movlt r0, #0
	strlt r0, [sp, #0x34]
	str r2, [r1, #0x134]
	ldr r2, [sp, #0x34]
	ldr r1, [sp, #4]
	ldr r0, [sp, #0x40]
	str r2, [r1, #0x138]
	str r0, [sp]
	ldr r1, [sp, #4]
	ldr r2, [sp, #0x38]
	ldr r3, [sp, #0x3c]
	mov r0, sb
	bl GpiStartSearch
	cmp r0, #0
	moveq r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_02309344: .word ov00_0231BA20
	arm_func_end GpiProfileSearch

	arm_func_start GpiOthersBuddyList
GpiOthersBuddyList: ; 0x02309348
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	mov r6, r1
	mov r5, r2
	add r1, sp, #4
	mov r2, #9
	mov r7, r0
	mov r4, r3
	bl GpiInitSearchData
	cmp r0, #0
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [sp, #4]
	ldr r0, [sp, #0x24]
	str r6, [r1, #0x14c]
	ldr r1, [sp, #4]
	ldr r3, [sp, #0x20]
	str r5, [r1, #0x150]
	str r0, [sp]
	ldr r1, [sp, #4]
	mov r0, r7
	mov r2, r4
	bl GpiStartSearch
	cmp r0, #0
	moveq r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end GpiOthersBuddyList

	arm_func_start GpiProcessSearch
GpiProcessSearch: ; 0x023093B4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xcc
	sub sp, sp, #0x400
	mov sl, r0
	ldr r0, [sl]
	str r1, [sp, #0x1c]
	ldr r1, [r1, #8]
	str r0, [sp, #0x2c]
	ldr r0, [sp, #0x1c]
	cmp r1, #0
	movne r4, #1
	moveq r4, #0
	ldr r6, [r0, #4]
	cmp r1, #0
	bne _02309440
	bl current_time_gsi
	ldr r2, [r6, #0x148]
	ldr r1, _0230A144 ; =0x0000EA60
	sub r0, r0, r2
	cmp r0, r1
	bls _02309440
	ldr r1, _0230A148 ; =0x00000D02
	mov r3, #1
	ldr r2, _0230A14C ; =ov00_0231BA34
	mov r0, sl
	str r3, [r6, #0x144]
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #0
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02309440:
	mov r1, #1
	ldr r0, _0230A150 ; =ov00_0231BA4C
	str r1, [sp]
	str r0, [sp, #4]
	ldr r1, [r6, #4]
	add r3, sp, #0x74
	mov r0, sl
	add r2, r6, #0x18
	bl GpiSendFromBuffer
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #0x1c]
	ldr r0, [r0, #0x14]
	cmp r0, #1
	bne _02309C8C
	ldr r1, [r6, #4]
	add r2, sp, #0x88
	mov r0, sl
	bl GpiCheckSocketConnect
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #0x88]
	cmp r0, #4
	bne _023094E0
	ldr r1, _0230A154 ; =0x00000D01
	ldr r2, _0230A158 ; =ov00_0231BA50
	mov r0, sl
	bl GpiSetError
	mov r0, sl
	mov r1, #4
	mov r2, #0
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #4
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023094E0:
	cmp r0, #3
	bne _0230B46C
	ldr r0, [r6]
	cmp r0, #1
	bne _023096CC
	ldr r2, _0230A15C ; =ov00_0231BA7C
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A160 ; =ov00_0231BA88
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [sp, #0x2c]
	add r1, r6, #0x18
	ldr r2, [r0, #0x198]
	mov r0, sl
	bl gpiAppendIntToBuffer
	ldr r2, _0230A164 ; =ov00_0231BA94
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a0]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A168 ; =ov00_0231BAA0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x60c]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A16C ; =ov00_0231BAB0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a4]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldrsb r0, [r6, #0x28]
	cmp r0, #0
	beq _023095C0
	ldr r2, _0230A170 ; =ov00_0231BABC
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x28
	bl gpiAppendStringToBuffer
_023095C0:
	ldrsb r0, [r6, #0x47]
	cmp r0, #0
	beq _023095EC
	ldr r2, _0230A174 ; =ov00_0231BAC4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x47
	bl gpiAppendStringToBuffer
_023095EC:
	ldrsb r0, [r6, #0x5c]
	cmp r0, #0
	beq _02309618
	ldr r2, _0230A178 ; =ov00_0231BAD4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x5c
	bl gpiAppendStringToBuffer
_02309618:
	ldrsb r0, [r6, #0x8f]
	cmp r0, #0
	beq _02309644
	ldr r2, _0230A17C ; =ov00_0231BADC
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x8f
	bl gpiAppendStringToBuffer
_02309644:
	ldrsb r0, [r6, #0xae]
	cmp r0, #0
	beq _02309670
	ldr r2, _0230A180 ; =ov00_0231BAE8
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0xae
	bl gpiAppendStringToBuffer
_02309670:
	ldr r0, [r6, #0x134]
	cmp r0, #0
	beq _0230969C
	ldr r2, _0230A184 ; =ov00_0231BAF4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [r6, #0x134]
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
_0230969C:
	ldr r0, [r6, #0x138]
	cmp r0, #0
	ble _02309C4C
	ldr r2, _0230A188 ; =ov00_0231BB00
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [r6, #0x138]
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	b _02309C4C
_023096CC:
	cmp r0, #2
	bne _0230972C
	ldr r2, _0230A18C ; =ov00_0231BB08
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A178 ; =ov00_0231BAD4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x5c
	bl gpiAppendStringToBuffer
	ldr r2, _0230A16C ; =ov00_0231BAB0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a4]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	b _02309C4C
_0230972C:
	cmp r0, #3
	bne _023097DC
	ldr r2, _0230A190 ; =ov00_0231BB10
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A178 ; =ov00_0231BAD4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x5c
	bl gpiAppendStringToBuffer
	add r0, r6, #0xcd
	add r1, sp, #0x9c
	bl PasswordEncryptString
	ldr r2, _0230A194 ; =ov00_0231BB18
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, sp, #0x9c
	bl gpiAppendStringToBuffer
	ldr r2, _0230A168 ; =ov00_0231BAA0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x60c]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A16C ; =ov00_0231BAB0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a4]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	b _02309C4C
_023097DC:
	cmp r0, #4
	bne _02309860
	ldr r2, _0230A198 ; =ov00_0231BB24
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A160 ; =ov00_0231BA88
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [sp, #0x2c]
	add r1, r6, #0x18
	ldr r2, [r0, #0x198]
	mov r0, sl
	bl gpiAppendIntToBuffer
	ldr r2, _0230A164 ; =ov00_0231BA94
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a0]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A19C ; =ov00_0231BB30
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [r6, #0x13c]
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	b _02309C4C
_02309860:
	cmp r0, #5
	bne _0230990C
	ldr r2, _0230A1A0 ; =ov00_0231BB3C
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A170 ; =ov00_0231BABC
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x28
	bl gpiAppendStringToBuffer
	ldr r2, _0230A178 ; =ov00_0231BAD4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x5c
	bl gpiAppendStringToBuffer
	ldr r2, _0230A16C ; =ov00_0231BAB0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a4]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	add r0, r6, #0xcd
	add r1, sp, #0x9c
	bl PasswordEncryptString
	ldr r2, _0230A194 ; =ov00_0231BB18
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, sp, #0x9c
	bl gpiAppendStringToBuffer
	b _02309C4C
_0230990C:
	cmp r0, #6
	bne _02309A4C
	ldr r2, _0230A1A4 ; =ov00_0231BB44
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A170 ; =ov00_0231BABC
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x28
	bl gpiAppendStringToBuffer
	ldr r2, _0230A178 ; =ov00_0231BAD4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x5c
	bl gpiAppendStringToBuffer
	add r0, r6, #0xcd
	add r1, sp, #0x9c
	bl PasswordEncryptString
	ldr r2, _0230A194 ; =ov00_0231BB18
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, sp, #0x9c
	bl gpiAppendStringToBuffer
	ldr r2, _0230A1A8 ; =ov00_0231BB50
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x608]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A168 ; =ov00_0231BAA0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x60c]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A174 ; =ov00_0231BAC4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x47
	bl gpiAppendStringToBuffer
	ldrsb r0, [r6, #0xec]
	cmp r0, #0
	beq _02309A24
	ldr r2, _0230A1AC ; =ov00_0231BB5C
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0xec
	bl gpiAppendStringToBuffer
_02309A24:
	ldr r2, _0230A16C ; =ov00_0231BAB0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [sp, #0x2c]
	add r1, r6, #0x18
	ldr r2, [r0, #0x1a4]
	mov r0, sl
	bl gpiAppendIntToBuffer
	b _02309C4C
_02309A4C:
	cmp r0, #7
	bne _02309AD4
	ldr r2, _0230A1B0 ; =ov00_0231BB64
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A160 ; =ov00_0231BA88
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [sp, #0x2c]
	add r1, r6, #0x18
	ldr r2, [r0, #0x198]
	mov r0, sl
	bl gpiAppendIntToBuffer
	ldr r2, _0230A164 ; =ov00_0231BA94
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a0]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A168 ; =ov00_0231BAA0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x60c]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	b _02309C4C
_02309AD4:
	cmp r0, #9
	bne _02309BF0
	ldr r2, _0230A1B4 ; =ov00_0231BB70
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A160 ; =ov00_0231BA88
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [sp, #0x2c]
	add r1, r6, #0x18
	ldr r2, [r0, #0x198]
	mov r0, sl
	bl gpiAppendIntToBuffer
	ldr r2, _0230A164 ; =ov00_0231BA94
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x1a0]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A1B8 ; =ov00_0231BB80
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [r6, #0x150]
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r2, _0230A1BC ; =ov00_0231BB8C
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [r6, #0x14c]
	cmp r0, #0
	beq _02309BC8
	ldr r2, [r0]
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r0, [r6, #0x150]
	mov r5, #1
	cmp r0, #1
	ble _02309BC8
	ldr r7, _0230A1C0 ; =ov00_0231BB94
_02309B94:
	mov r0, sl
	mov r2, r7
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r1, [r6, #0x14c]
	mov r0, sl
	ldr r2, [r1, r5, lsl #2]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
	ldr r0, [r6, #0x150]
	add r5, r5, #1
	cmp r5, r0
	blt _02309B94
_02309BC8:
	ldr r2, _0230A168 ; =ov00_0231BAA0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [sp, #0x2c]
	add r1, r6, #0x18
	ldr r2, [r0, #0x60c]
	mov r0, sl
	bl gpiAppendIntToBuffer
	b _02309C4C
_02309BF0:
	cmp r0, #8
	bne _02309C4C
	ldr r2, _0230A1C4 ; =ov00_0231BB98
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A1C8 ; =ov00_0231BBA8
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	mov r0, sl
	add r1, r6, #0x18
	add r2, r6, #0x47
	bl gpiAppendStringToBuffer
	ldr r2, _0230A168 ; =ov00_0231BAA0
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, [sp, #0x2c]
	mov r0, sl
	ldr r2, [r2, #0x60c]
	add r1, r6, #0x18
	bl gpiAppendIntToBuffer
_02309C4C:
	ldr r2, _0230A1CC ; =ov00_0231BBB8
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A1D0 ; =ov00_02328804
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r2, _0230A1D4 ; =ov00_0231BBC4
	mov r0, sl
	add r1, r6, #0x18
	bl gpiAppendStringToBuffer
	ldr r0, [sp, #0x1c]
	mov r1, #4
	str r1, [r0, #0x14]
	b _0230B46C
_02309C8C:
	cmp r0, #4
	bne _0230B46C
	add r1, sp, #0x74
	ldr r0, _0230A150 ; =ov00_0231BA4C
	str r1, [sp]
	str r0, [sp, #4]
	ldr r1, [r6, #4]
	add r3, sp, #0x78
	mov r0, sl
	add r2, r6, #8
	bl GpiRecvToBuffer
	cmp r0, #0
	beq _02309D00
	cmp r0, #3
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230A154 ; =0x00000D01
	ldr r2, _0230A1D8 ; =ov00_0231BBCC
	mov r0, sl
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #0
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02309D00:
	ldr r0, [sp, #0x1c]
	ldr r0, [r0, #8]
	cmp r0, #0
	beq _02309D60
	bl current_time_gsi
	ldr r2, [r6, #0x148]
	ldr r1, _0230A144 ; =0x0000EA60
	sub r0, r0, r2
	cmp r0, r1
	bls _02309D60
	ldr r1, _0230A148 ; =0x00000D02
	mov r3, #1
	ldr r2, _0230A14C ; =ov00_0231BA34
	mov r0, sl
	str r3, [r6, #0x144]
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #0
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02309D60:
	ldr r0, [r6, #8]
	ldr r1, _0230A1D4 ; =ov00_0231BBC4
	bl strstr
	cmp r0, #0
	beq _0230B46C
	mov r0, #0
	str r0, [sp, #0x84]
	ldr r0, [sp, #0x1c]
	mov r1, #5
	str r1, [r0, #0x14]
	ldr r1, [r6, #8]
	mov r0, sl
	mov r2, #1
	bl GpiCheckForError
	cmp r0, #0
	beq _02309DB8
	add sp, sp, #0xcc
	mov r0, #1
	str r0, [r6, #0x144]
	add sp, sp, #0x400
	mov r0, #4
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02309DB8:
	ldr r0, [r6]
	cmp r0, #1
	bne _0230A214
	ldr r1, _0230A1DC ; =0x00000601
	mov r0, #0
	add r4, sp, #0x200
	str r0, [sp, #0x30]
	str r0, [sp, #0x8c]
	str r0, [sp, #0x90]
	str r0, [sp, #0x98]
	str r1, [sp, #0x94]
	add r4, r4, #0xc9
	add r5, sp, #0xc9
	add fp, sp, #0x84
_02309DF0:
	str r5, [sp]
	ldr r1, [r6, #8]
	mov r0, sl
	mov r2, fp
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230A1E0 ; =ov00_0231BBF8
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _02309E8C
	str r5, [sp]
	ldr r1, [r6, #8]
	mov r0, sl
	mov r2, fp
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230A1E4 ; =ov00_0231BC00
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _02309E80
	ldr r1, _0230A1E8 ; =ov00_0231BC08
	mov r0, r5
	bl strcmp
	cmp r0, #0
	movne r0, #0x600
	strne r0, [sp, #0x94]
_02309E80:
	mov r0, #1
	str r0, [sp, #0x30]
	b _0230A078
_02309E8C:
	ldr r1, _0230A1EC ; =ov00_0231BC0C
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A048
	ldr r1, [sp, #0x90]
	ldr r0, [sp, #0x98]
	add r2, r1, #1
	mov r1, #0xac
	mul r1, r2, r1
	str r2, [sp, #0x90]
	bl gsirealloc
	movs r7, r0
	str r7, [sp, #0x98]
	bne _02309EE4
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02309EE4:
	ldr r0, [sp, #0x90]
	mov r1, #0
	sub r2, r0, #1
	mov r0, #0xac
	mul r8, r2, r0
	add sb, r7, r8
	mov r0, sb
	mov r2, #0xac
	bl memset
	mov r0, r5
	bl atoi
	str r0, [r7, r8]
	mov r8, #0
_02309F18:
	ldr r7, [sp, #0x84]
	mov r0, sl
	str r5, [sp]
	ldr r1, [r6, #8]
	mov r2, fp
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230A1F4 ; =ov00_0231BC10
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _02309F6C
	add r0, sb, #4
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy_gsi
	b _0230A03C
_02309F6C:
	ldr r1, _0230A1F8 ; =ov00_0231BC18
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _02309F94
	add r0, sb, #0x23
	mov r1, r5
	mov r2, #0x15
	bl strzcpy_gsi
	b _0230A03C
_02309F94:
	ldr r1, _0230A1FC ; =ov00_0231BC24
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _02309FBC
	add r0, sb, #0x38
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy_gsi
	b _0230A03C
_02309FBC:
	ldr r1, _0230A200 ; =ov00_0231BC30
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _02309FE4
	add r0, sb, #0x57
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy_gsi
	b _0230A03C
_02309FE4:
	ldr r1, _0230A204 ; =ov00_0231BC3C
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A00C
	add r0, sb, #0x76
	mov r1, r5
	mov r2, #0x33
	bl strzcpy_gsi
	b _0230A03C
_0230A00C:
	ldr r1, _0230A1EC ; =ov00_0231BC0C
	mov r0, r4
	bl strcmp
	cmp r0, #0
	beq _0230A034
	ldr r1, _0230A1E0 ; =ov00_0231BBF8
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A03C
_0230A034:
	str r7, [sp, #0x84]
	mov r8, #1
_0230A03C:
	cmp r8, #0
	beq _02309F18
	b _0230A078
_0230A048:
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A078:
	ldr r0, [sp, #0x30]
	cmp r0, #0
	beq _02309DF0
	ldr r0, [sp, #0x1c]
	ldr r4, [sp, #0x94]
	ldr r3, [r0, #0xc]
	ldr r2, [r0, #0x10]
	str r3, [sp, #0x7c]
	str r2, [sp, #0x80]
	cmp r3, #0
	beq _0230A0B0
	add r1, sp, #0x8c
	mov r0, sl
	blx r3
_0230A0B0:
	cmp r4, #0x600
	ldreq r0, [sp, #0x94]
	cmpeq r0, #0x600
	bne _0230A130
	add r0, r6, #0x8f
	str r0, [sp]
	add r0, r6, #0xae
	str r0, [sp, #4]
	ldr r1, [r6, #0x134]
	mov r0, sl
	str r1, [sp, #8]
	ldr r3, [sp, #0x90]
	ldr r2, [r6, #0x138]
	add r1, r6, #0x28
	add r2, r3, r2
	str r2, [sp, #0xc]
	ldr r2, [sp, #0x1c]
	ldr r3, [r2, #8]
	add r2, r6, #0x47
	str r3, [sp, #0x10]
	ldr r3, [sp, #0x1c]
	ldr r4, [r3, #0xc]
	add r3, r6, #0x5c
	str r4, [sp, #0x14]
	ldr r4, [sp, #0x1c]
	ldr r4, [r4, #0x10]
	str r4, [sp, #0x18]
	bl GpiProfileSearch
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A130:
	ldr r0, [sp, #0x98]
	bl gsifree
	mov r0, #0
	str r0, [sp, #0x98]
	b _0230B460
	.align 2, 0
_0230A144: .word 0x0000EA60
_0230A148: .word 0x00000D02
_0230A14C: .word ov00_0231BA34
_0230A150: .word ov00_0231BA4C
_0230A154: .word 0x00000D01
_0230A158: .word ov00_0231BA50
_0230A15C: .word ov00_0231BA7C
_0230A160: .word ov00_0231BA88
_0230A164: .word ov00_0231BA94
_0230A168: .word ov00_0231BAA0
_0230A16C: .word ov00_0231BAB0
_0230A170: .word ov00_0231BABC
_0230A174: .word ov00_0231BAC4
_0230A178: .word ov00_0231BAD4
_0230A17C: .word ov00_0231BADC
_0230A180: .word ov00_0231BAE8
_0230A184: .word ov00_0231BAF4
_0230A188: .word ov00_0231BB00
_0230A18C: .word ov00_0231BB08
_0230A190: .word ov00_0231BB10
_0230A194: .word ov00_0231BB18
_0230A198: .word ov00_0231BB24
_0230A19C: .word ov00_0231BB30
_0230A1A0: .word ov00_0231BB3C
_0230A1A4: .word ov00_0231BB44
_0230A1A8: .word ov00_0231BB50
_0230A1AC: .word ov00_0231BB5C
_0230A1B0: .word ov00_0231BB64
_0230A1B4: .word ov00_0231BB70
_0230A1B8: .word ov00_0231BB80
_0230A1BC: .word ov00_0231BB8C
_0230A1C0: .word ov00_0231BB94
_0230A1C4: .word ov00_0231BB98
_0230A1C8: .word ov00_0231BBA8
_0230A1CC: .word ov00_0231BBB8
_0230A1D0: .word ov00_02328804
_0230A1D4: .word ov00_0231BBC4
_0230A1D8: .word ov00_0231BBCC
_0230A1DC: .word 0x00000601
_0230A1E0: .word ov00_0231BBF8
_0230A1E4: .word ov00_0231BC00
_0230A1E8: .word ov00_0231BC08
_0230A1EC: .word ov00_0231BC0C
_0230A1F0: .word ov00_0231B95C
_0230A1F4: .word ov00_0231BC10
_0230A1F8: .word ov00_0231BC18
_0230A1FC: .word ov00_0231BC24
_0230A200: .word ov00_0231BC30
_0230A204: .word ov00_0231BC3C
_0230A208: .word ov00_0231BC44
_0230A20C: .word ov00_0231BC6C
_0230A210: .word ov00_0231BC70
_0230A214:
	cmp r0, #2
	bne _0230A340
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x34]
	str r0, [sp, #0x38]
	cmp r1, #0
	beq _0230B460
	add r0, sp, #0xc9
	str r0, [sp]
	add r3, sp, #0x200
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	add r3, r3, #0xc9
	mov r0, sl
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x200
	ldr r1, _0230A20C ; =ov00_0231BC6C
	add r0, r0, #0xc9
	bl strcmp
	cmp r0, #0
	beq _0230A2B0
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A2B0:
	mov r0, #0x3c
	bl gsimalloc
	movs r4, r0
	bne _0230A2DC
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A2DC:
	mov r0, #0
	str r0, [r4]
	add r0, r4, #4
	add r1, r6, #0x5c
	mov r2, #0x33
	bl strzcpy_gsi
	ldrsb r0, [sp, #0xc9]
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x34
	cmp r0, #0x30
	moveq r0, #0
	movne r0, #1
	str r0, [r4, #0x38]
	str r1, [sp]
	mov r1, #0
	str r1, [sp, #4]
	mov r0, sl
	mov r3, r4
	ldmia r2, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _0230B460
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A340:
	cmp r0, #3
	bne _0230A654
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x3c]
	str r0, [sp, #0x40]
	cmp r1, #0
	beq _0230B460
	mov r0, #0x44
	bl gsimalloc
	movs r8, r0
	bne _0230A390
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A390:
	mov r2, #0
	add r0, r8, #4
	add r1, r6, #0x5c
	str r2, [r8]
	bl strcpy
	mov r1, #0
	str r1, [r8, #0x38]
	str r1, [r8, #0x3c]
	add r3, sp, #0x200
	add r0, sp, #0xc9
	str r1, [r8, #0x40]
	str r0, [sp]
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	add r3, r3, #0xc9
	mov r0, sl
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x200
	ldr r1, _0230A210 ; =ov00_0231BC70
	add r0, r0, #0xc9
	bl strcmp
	cmp r0, #0
	beq _0230A42C
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A42C:
	add r4, sp, #0x200
	ldr fp, _0230A1F4 ; =ov00_0231BC10
	mov sb, #0
	add r4, r4, #0xc9
	add r7, sp, #0xc9
	add r5, sp, #0x84
_0230A444:
	str r7, [sp]
	ldr r1, [r6, #8]
	mov r0, sl
	mov r2, r5
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r4
	mov r1, fp
	bl strcmp
	cmp r0, #0
	bne _0230A51C
	ldr r0, [r8, #0x3c]
	ldr r1, [r8, #0x38]
	add r1, r1, #1
	mov r1, r1, lsl #2
	bl gsirealloc
	cmp r0, #0
	bne _0230A4B8
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A4B8:
	str r0, [r8, #0x3c]
	mov r0, #0x1f
	bl gsimalloc
	cmp r0, #0
	bne _0230A4E8
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A4E8:
	ldr r3, [r8, #0x3c]
	ldr r2, [r8, #0x38]
	mov r1, r7
	str r0, [r3, r2, lsl #2]
	ldr r3, [r8, #0x3c]
	ldr r0, [r8, #0x38]
	mov r2, #0x1f
	ldr r0, [r3, r0, lsl #2]
	bl strzcpy_gsi
	ldr r0, [r8, #0x38]
	add r0, r0, #1
	str r0, [r8, #0x38]
	b _0230A614
_0230A51C:
	ldr r1, _0230A1F8 ; =ov00_0231BC18
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A5CC
	ldr r0, [r8, #0x38]
	cmp r0, #0
	ble _0230A614
	mov r1, r0, lsl #2
	ldr r0, [r8, #0x40]
	bl gsirealloc
	cmp r0, #0
	bne _0230A56C
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A56C:
	str r0, [r8, #0x40]
	mov r0, #0x15
	bl gsimalloc
	cmp r0, #0
	bne _0230A59C
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A59C:
	ldr r3, [r8, #0x40]
	ldr r2, [r8, #0x38]
	mov r1, r7
	add r2, r3, r2, lsl #2
	str r0, [r2, #-4]
	ldr r3, [r8, #0x40]
	ldr r0, [r8, #0x38]
	mov r2, #0x15
	add r0, r3, r0, lsl #2
	ldr r0, [r0, #-4]
	bl strzcpy_gsi
	b _0230A614
_0230A5CC:
	ldr r1, _0230B494 ; =ov00_0231BC74
	mov r0, r4
	bl strcmp
	cmp r0, #0
	moveq sb, #1
	beq _0230A614
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A614:
	cmp sb, #0
	beq _0230A444
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x3c
	str r1, [sp]
	mov r1, #3
	str r1, [sp, #4]
	mov r0, sl
	mov r3, r8
	ldmia r2, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _0230B460
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A654:
	cmp r0, #4
	bne _0230A8EC
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x44]
	str r0, [sp, #0x48]
	cmp r1, #0
	beq _0230B460
	mov r0, #0x10
	bl gsimalloc
	movs fp, r0
	bne _0230A6A4
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A6A4:
	ldr r1, [r6, #0x13c]
	mov r0, #0
	stmia fp, {r0, r1}
	str r0, [fp, #8]
	add r4, sp, #0x200
	str r0, [sp, #0x20]
	str r0, [fp, #0xc]
	add r4, r4, #0xc9
	add r5, sp, #0xc9
_0230A6C8:
	str r5, [sp]
	ldr r1, [r6, #8]
	mov r0, sl
	add r2, sp, #0x84
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230B498 ; =ov00_0231BC7C
	mov r0, r4
	bl strcmp
	cmp r0, #0
	moveq r0, #1
	streq r0, [sp, #0x20]
	beq _0230A8A8
	ldr r1, _0230B49C ; =ov00_0231BC84
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A878
	ldr r0, [fp, #8]
	add r2, r0, #1
	mov r0, #0x128
	mul r1, r2, r0
	str r2, [fp, #8]
	ldr r0, [fp, #0xc]
	bl gsirealloc
	str r0, [fp, #0xc]
	movs r8, r0
	bne _0230A764
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A764:
	ldr r0, [fp, #8]
	mov r1, #0
	sub r2, r0, #1
	mov r0, #0x128
	mul sb, r2, r0
	add r7, r8, sb
	mov r0, r7
	mov r2, #0x128
	bl memset
	mov r0, #1
	str r0, [r7, #0x24]
	mov r0, r5
	bl atoi
	str r0, [r8, sb]
	mov r8, #0
_0230A7A0:
	ldr sb, [sp, #0x84]
	mov r0, sl
	str r5, [sp]
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230B4A0 ; =ov00_0231BC88
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A7F4
	add r0, r7, #0x28
	mov r1, r5
	mov r2, #0x100
	bl strzcpy_gsi
	b _0230A818
_0230A7F4:
	ldr r1, _0230A1F4 ; =ov00_0231BC10
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A818
	add r0, r7, #4
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy_gsi
_0230A818:
	ldr r1, _0230B4A4 ; =ov00_0231BC90
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A83C
	mov r0, r5
	bl atoi
	str r0, [r7, #0x24]
	b _0230A86C
_0230A83C:
	ldr r1, _0230B49C ; =ov00_0231BC84
	mov r0, r4
	bl strcmp
	cmp r0, #0
	beq _0230A864
	ldr r1, _0230B498 ; =ov00_0231BC7C
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230A86C
_0230A864:
	str sb, [sp, #0x84]
	mov r8, #1
_0230A86C:
	cmp r8, #0
	beq _0230A7A0
	b _0230A8A8
_0230A878:
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A8A8:
	ldr r0, [sp, #0x20]
	cmp r0, #0
	beq _0230A6C8
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x44
	str r1, [sp]
	mov r1, #4
	str r1, [sp, #4]
	mov r0, sl
	mov r3, fp
	ldmia r2, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _0230B460
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A8EC:
	cmp r0, #5
	bne _0230AA64
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x4c]
	str r0, [sp, #0x50]
	cmp r1, #0
	beq _0230B460
	add r0, sp, #0xc9
	str r0, [sp]
	add r3, sp, #0x200
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	add r3, r3, #0xc9
	mov r0, sl
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x200
	ldr r1, _0230B4A8 ; =ov00_0231BC9C
	add r0, r0, #0xc9
	bl strcmp
	cmp r0, #0
	beq _0230A988
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A988:
	add r0, sp, #0xc9
	bl atoi
	movs r4, r0
	beq _0230A9A8
	ldr r0, [sp, #0x2c]
	mov r5, #0
	str r4, [r0, #0x5b8]
	b _0230AA00
_0230A9A8:
	ldr r0, [r6, #8]
	ldr r1, _0230B4AC ; =ov00_0231BCA0
	add r2, sp, #0xc9
	mov r3, #0x200
	bl GpiValueForKey
	cmp r0, #0
	bne _0230A9F4
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230A9F4:
	add r0, sp, #0xc9
	bl atoi
	mov r5, r0
_0230AA00:
	mov r0, #8
	bl gsimalloc
	movs r3, r0
	bne _0230AA2C
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AA2C:
	stmia r3, {r4, r5}
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x4c
	str r1, [sp]
	mov r1, #0
	str r1, [sp, #4]
	mov r0, sl
	ldmia r2, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _0230B460
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AA64:
	cmp r0, #6
	bne _0230ABE0
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x54]
	str r0, [sp, #0x58]
	cmp r1, #0
	beq _0230B460
	add r0, sp, #0xc9
	str r0, [sp]
	add r3, sp, #0x200
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	add r3, r3, #0xc9
	mov r0, sl
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x200
	ldr r1, _0230B4B0 ; =ov00_0231BCA8
	add r0, r0, #0xc9
	bl strcmp
	cmp r0, #0
	beq _0230AB00
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AB00:
	add r0, sp, #0xc9
	bl atoi
	movs r4, r0
	ldrne r0, [sp, #0x2c]
	ldr r1, _0230B4AC ; =ov00_0231BCA0
	strne r4, [r0, #0x5b8]
	ldr r0, [r6, #8]
	add r2, sp, #0xc9
	mov r3, #0x200
	bl GpiValueForKey
	cmp r0, #0
	bne _0230AB70
	cmp r4, #0
	bne _0230AB68
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AB68:
	mov r5, #0
	b _0230AB7C
_0230AB70:
	add r0, sp, #0xc9
	bl atoi
	mov r5, r0
_0230AB7C:
	mov r0, #8
	bl gsimalloc
	movs r3, r0
	bne _0230ABA8
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230ABA8:
	stmia r3, {r4, r5}
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x54
	str r1, [sp]
	mov r1, #0
	str r1, [sp, #4]
	mov r0, sl
	ldmia r2, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _0230B460
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230ABE0:
	cmp r0, #7
	bne _0230AF48
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x5c]
	str r0, [sp, #0x60]
	cmp r1, #0
	beq _0230B460
	mov r0, #0xc
	bl gsimalloc
	movs fp, r0
	bne _0230AC30
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AC30:
	mov r1, #0
	str r1, [fp]
	str r1, [fp, #4]
	add r0, sp, #0xc9
	str r1, [fp, #8]
	str r0, [sp]
	add r3, sp, #0x200
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	add r3, r3, #0xc9
	mov r0, sl
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x200
	ldr r1, _0230B4B4 ; =ov00_0231BCAC
	add r0, r0, #0xc9
	bl strcmp
	cmp r0, #0
	beq _0230ACB8
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230ACB8:
	mov r0, #0
	add r4, sp, #0x200
	str r0, [sp, #0x24]
	add r4, r4, #0xc9
	add r5, sp, #0xc9
_0230ACCC:
	str r5, [sp]
	ldr r1, [r6, #8]
	mov r0, sl
	add r2, sp, #0x84
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230B4B8 ; =ov00_0231BCB4
	mov r0, r4
	bl strcmp
	cmp r0, #0
	moveq r0, #1
	streq r0, [sp, #0x24]
	beq _0230AF04
	ldr r1, _0230B4BC ; =ov00_0231BCBC
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230AED4
	ldr r1, [fp, #4]
	ldr r0, [fp, #8]
	add r2, r1, #1
	mov r1, #0xac
	mul r1, r2, r1
	bl gsirealloc
	cmp r0, #0
	bne _0230AD60
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AD60:
	str r0, [fp, #8]
	ldr r2, [fp, #4]
	mov r8, r0
	mov r0, #0xac
	mul sb, r2, r0
	add r7, r8, sb
	mov r1, #0
	mov r0, r7
	mov r2, #0xac
	bl memset
	ldr r1, [fp, #4]
	mov r0, r5
	add r1, r1, #1
	str r1, [fp, #4]
	bl atoi
	str r0, [r8, sb]
	mov r8, #0
_0230ADA4:
	ldr sb, [sp, #0x84]
	mov r0, sl
	str r5, [sp]
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230A1F4 ; =ov00_0231BC10
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230ADF8
	add r0, r7, #4
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy_gsi
	b _0230AEC8
_0230ADF8:
	ldr r1, _0230A1F8 ; =ov00_0231BC18
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230AE20
	add r0, r7, #0x23
	mov r1, r5
	mov r2, #0x15
	bl strzcpy_gsi
	b _0230AEC8
_0230AE20:
	ldr r1, _0230B4C0 ; =ov00_0231BCC0
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230AE48
	add r0, r7, #0x38
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy_gsi
	b _0230AEC8
_0230AE48:
	ldr r1, _0230B4C4 ; =ov00_0231BCC8
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230AE70
	add r0, r7, #0x57
	mov r1, r5
	mov r2, #0x1f
	bl strzcpy_gsi
	b _0230AEC8
_0230AE70:
	ldr r1, _0230A204 ; =ov00_0231BC3C
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230AE98
	add r0, r7, #0x76
	mov r1, r5
	mov r2, #0x33
	bl strzcpy_gsi
	b _0230AEC8
_0230AE98:
	ldr r1, _0230B4BC ; =ov00_0231BCBC
	mov r0, r4
	bl strcmp
	cmp r0, #0
	beq _0230AEC0
	ldr r1, _0230B4B8 ; =ov00_0231BCB4
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230AEC8
_0230AEC0:
	str sb, [sp, #0x84]
	mov r8, #1
_0230AEC8:
	cmp r8, #0
	beq _0230ADA4
	b _0230AF04
_0230AED4:
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AF04:
	ldr r0, [sp, #0x24]
	cmp r0, #0
	beq _0230ACCC
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x5c
	str r1, [sp]
	mov r1, #8
	str r1, [sp, #4]
	mov r0, sl
	mov r3, fp
	ldmia r2, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _0230B460
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AF48:
	cmp r0, #9
	bne _0230B220
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x64]
	str r0, [sp, #0x68]
	cmp r1, #0
	beq _0230B460
	mov r0, #0xc
	bl gsimalloc
	movs fp, r0
	bne _0230AF98
	ldr r1, _0230A1F0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230AF98:
	mov r1, #0
	str r1, [fp]
	str r1, [fp, #4]
	add r0, sp, #0xc9
	str r1, [fp, #8]
	str r0, [sp]
	add r3, sp, #0x200
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	add r3, r3, #0xc9
	mov r0, sl
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x200
	ldr r1, _0230B4C8 ; =ov00_0231BCD0
	add r0, r0, #0xc9
	bl strcmp
	cmp r0, #0
	beq _0230B020
	ldr r2, _0230A208 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B020:
	mov r0, #0
	add r4, sp, #0x200
	str r0, [sp, #0x28]
	add r4, r4, #0xc9
	add r5, sp, #0xc9
_0230B034:
	str r5, [sp]
	ldr r1, [r6, #8]
	mov r0, sl
	add r2, sp, #0x84
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230B4CC ; =ov00_0231BCDC
	mov r0, r4
	bl strcmp
	cmp r0, #0
	moveq r0, #1
	streq r0, [sp, #0x28]
	beq _0230B1DC
	ldr r1, _0230B4BC ; =ov00_0231BCBC
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230B1AC
	ldr r1, [fp, #4]
	ldr r0, [fp, #8]
	add r2, r1, #1
	mov r1, #0x1c
	mul r1, r2, r1
	bl gsirealloc
	cmp r0, #0
	bne _0230B0C8
	ldr r1, _0230B4D0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B0C8:
	str r0, [fp, #8]
	ldr r3, [fp, #4]
	mov r1, #0x1c
	mla r7, r3, r1, r0
	mov r2, #7
	mov r1, r7
_0230B0E0:
	mov r0, #0
	strb r0, [r1]
	strb r0, [r1, #1]
	strb r0, [r1, #2]
	strb r0, [r1, #3]
	add r1, r1, #4
	subs r2, r2, #1
	bne _0230B0E0
	ldr r1, [fp, #4]
	mov r0, r5
	add r1, r1, #1
	str r1, [fp, #4]
	bl atoi
	str r0, [r7]
	mov r8, #0
_0230B11C:
	ldr sb, [sp, #0x84]
	mov r0, sl
	str r5, [sp]
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230B4D4 ; =ov00_0231BC18
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230B170
	add r0, r7, #4
	mov r1, r5
	mov r2, #0x15
	bl strzcpy_gsi
	b _0230B1A0
_0230B170:
	ldr r1, _0230B4BC ; =ov00_0231BCBC
	mov r0, r4
	bl strcmp
	cmp r0, #0
	beq _0230B198
	ldr r1, _0230B4CC ; =ov00_0231BCDC
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230B1A0
_0230B198:
	str sb, [sp, #0x84]
	mov r8, #1
_0230B1A0:
	cmp r8, #0
	beq _0230B11C
	b _0230B1DC
_0230B1AC:
	ldr r2, _0230B4D8 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B1DC:
	ldr r0, [sp, #0x28]
	cmp r0, #0
	beq _0230B034
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x64
	str r1, [sp]
	mov r1, #0xd
	str r1, [sp, #4]
	mov r0, sl
	mov r3, fp
	ldmia r2, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	beq _0230B460
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B220:
	cmp r0, #8
	bne _0230B460
	ldr r0, [sp, #0x1c]
	ldr r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	str r1, [sp, #0x6c]
	str r0, [sp, #0x70]
	cmp r1, #0
	beq _0230B460
	mov r0, #0xc
	mov r7, #0
	bl gsimalloc
	movs r8, r0
	bne _0230B274
	ldr r1, _0230B4D0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B274:
	mov r1, r7
	str r1, [r8]
	str r1, [r8, #4]
	add r0, sp, #0xc9
	str r1, [r8, #8]
	str r0, [sp]
	add r3, sp, #0x200
	ldr r1, [r6, #8]
	add r2, sp, #0x84
	add r3, r3, #0xc9
	mov r0, sl
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0x200
	ldr r1, _0230B4DC ; =ov00_0231BCE4
	add r0, r0, #0xc9
	bl strcmp
	cmp r0, #0
	beq _0230B2FC
	ldr r2, _0230B4D8 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B2FC:
	add r0, sp, #0xc9
	bl atoi
	str r0, [r8, #4]
	mov r0, r0, lsl #2
	bl gsimalloc
	str r0, [r8, #8]
	cmp r0, #0
	bne _0230B338
	ldr r1, _0230B4D0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B338:
	add r4, sp, #0x200
	mov sb, r7
	add r4, r4, #0xc9
	add r5, sp, #0xc9
	add fp, sp, #0x84
_0230B34C:
	str r5, [sp]
	ldr r1, [r6, #8]
	mov r0, sl
	mov r2, fp
	mov r3, r4
	bl GpiReadKeyAndValue
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _0230B4E0 ; =ov00_0231BC10
	mov r0, r4
	bl strcmp
	cmp r0, #0
	bne _0230B3D8
	mov r0, #0x15
	bl gsimalloc
	ldr r1, [r8, #8]
	str r0, [r1, r7, lsl #2]
	ldr r0, [r8, #8]
	ldr r0, [r0, r7, lsl #2]
	cmp r0, #0
	bne _0230B3C4
	ldr r1, _0230B4D0 ; =ov00_0231B95C
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B3C4:
	mov r1, r5
	mov r2, #0x15
	bl strzcpy_gsi
	add r7, r7, #1
	b _0230B424
_0230B3D8:
	ldr r1, _0230B4E4 ; =ov00_0231BCE8
	mov r0, r4
	bl strcmp
	cmp r0, #0
	streq r7, [r8, #4]
	moveq sb, #1
	beq _0230B424
	ldr r2, _0230B4D8 ; =ov00_0231BC44
	mov r0, sl
	mov r1, #1
	bl GpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, #1
	bl GpiCallErrorCallback
	add sp, sp, #0xcc
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B424:
	cmp sb, #0
	beq _0230B34C
	ldr r1, [sp, #0x1c]
	add r2, sp, #0x6c
	str r1, [sp]
	mov r1, #9
	str r1, [sp, #4]
	mov r0, sl
	mov r3, r8
	ldmia r2, {r1, r2}
	bl GpiAddCallback
	cmp r0, #0
	addne sp, sp, #0xcc
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230B460:
	mov r0, #1
	str r0, [r6, #0x144]
	mov r4, #0
_0230B46C:
	cmp r4, #0
	beq _0230B47C
	mov r0, #0xa
	bl msleep
_0230B47C:
	cmp r4, #0
	bne _02309440
	mov r0, #0
	add sp, sp, #0xcc
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0230B494: .word ov00_0231BC74
_0230B498: .word ov00_0231BC7C
_0230B49C: .word ov00_0231BC84
_0230B4A0: .word ov00_0231BC88
_0230B4A4: .word ov00_0231BC90
_0230B4A8: .word ov00_0231BC9C
_0230B4AC: .word ov00_0231BCA0
_0230B4B0: .word ov00_0231BCA8
_0230B4B4: .word ov00_0231BCAC
_0230B4B8: .word ov00_0231BCB4
_0230B4BC: .word ov00_0231BCBC
_0230B4C0: .word ov00_0231BCC0
_0230B4C4: .word ov00_0231BCC8
_0230B4C8: .word ov00_0231BCD0
_0230B4CC: .word ov00_0231BCDC
_0230B4D0: .word ov00_0231B95C
_0230B4D4: .word ov00_0231BC18
_0230B4D8: .word ov00_0231BC44
_0230B4DC: .word ov00_0231BCE4
_0230B4E0: .word ov00_0231BC10
_0230B4E4: .word ov00_0231BCE8
	arm_func_end GpiProcessSearch

	arm_func_start GpiProcessSearches
GpiProcessSearches: ; 0x0230B4E8
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r7, r0
	ldr r6, [r7]
	mov r5, #0
	ldr r0, [r6, #0x238]
	cmp r0, #0
	ble _0230B5F4
	mov r0, r0, lsl #2
	bl gsimalloc
	movs r4, r0
	bne _0230B528
	ldr r1, _0230B5FC ; =ov00_0231B95C
	mov r0, r7
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_0230B528:
	ldr r2, [r6, #0x5c4]
	cmp r2, #0
	beq _0230B57C
	mov r1, #1
_0230B538:
	ldr r0, [r2]
	cmp r0, #3
	bne _0230B570
	ldr r0, [r2, #0x14]
	cmp r0, #5
	beq _0230B570
	ldr r0, [r2, #4]
	ldr r0, [r0, #0x140]
	cmp r0, #0
	bne _0230B570
	str r2, [r4, r5, lsl #2]
	ldr r0, [r2, #4]
	add r5, r5, #1
	str r1, [r0, #0x140]
_0230B570:
	ldr r2, [r2, #0x20]
	cmp r2, #0
	bne _0230B538
_0230B57C:
	cmp r5, #0
	mov r6, #0
	ble _0230B5AC
_0230B588:
	ldr r1, [r4, r6, lsl #2]
	mov r0, r7
	bl GpiProcessSearch
	cmp r0, #0
	ldrne r1, [r4, r6, lsl #2]
	add r6, r6, #1
	strne r0, [r1, #0x1c]
	cmp r6, r5
	blt _0230B588
_0230B5AC:
	cmp r5, #0
	mov r6, #0
	ble _0230B5EC
	mov r8, r6
_0230B5BC:
	ldr r0, [r4, r6, lsl #2]
	ldr r0, [r0, #4]
	str r8, [r0, #0x140]
	ldr r0, [r0, #0x144]
	cmp r0, #0
	beq _0230B5E0
	ldr r1, [r4, r6, lsl #2]
	mov r0, r7
	bl GpiRemoveOperation
_0230B5E0:
	add r6, r6, #1
	cmp r6, r5
	blt _0230B5BC
_0230B5EC:
	mov r0, r4
	bl gsifree
_0230B5F4:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0230B5FC: .word ov00_0231B95C
	arm_func_end GpiProcessSearches

