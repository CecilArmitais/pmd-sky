	.include "asm/macros.inc"
	.include "include/qr2.inc"

	.text

	arm_func_start qr2_init_socketA
qr2_init_socketA: ; 0x023127EC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x40
	movs r5, r0
	mov r8, r1
	mov r4, r2
	mov r7, r3
	ldreq r6, _02312998 ; =ov00_0231BF8C
	beq _0231281C
	ldr r0, _0231299C ; =0x00000D94
	bl gsimalloc
	mov r6, r0
	str r0, [r5]
_0231281C:
	bl current_time
	bl srand
	mov r1, r7
	add r0, r6, #4
	bl strcpy
	ldr r1, [sp, #0x58]
	add r0, r6, #0x44
	bl strcpy
	str r4, [r6, #0xc0]
	mov r5, #0
	str r5, [r6, #0xac]
	str r5, [r6, #0xb0]
	str r8, [r6]
	mov r1, #1
	str r1, [r6, #0xb8]
	ldr r0, [sp, #0x7c]
	ldr r1, [sp, #0x64]
	str r0, [r6, #0x10c]
	str r1, [r6, #0x88]
	ldr r0, [sp, #0x68]
	ldr r1, [sp, #0x6c]
	str r0, [r6, #0x8c]
	str r1, [r6, #0x90]
	ldr r0, [sp, #0x70]
	ldr r1, [sp, #0x74]
	str r0, [r6, #0x94]
	ldr r0, [sp, #0x78]
	str r1, [r6, #0x98]
	str r0, [r6, #0x9c]
	str r5, [r6, #0xa0]
	str r5, [r6, #0xa4]
	ldr r0, [sp, #0x5c]
	str r5, [r6, #0xd4]
	str r0, [r6, #0xbc]
	ldr r0, [sp, #0x60]
	str r5, [r6, #0xc4]
	str r0, [r6, #0xc8]
	str r5, [r6, #0x104]
	add r0, r6, #0x100
	strh r5, [r0, #8]
	str r5, [r6, #0xa8]
	str r5, [r6, #0xb4]
	ldr r4, _023129A0 ; =0x80808081
	strb r5, [r6, #0x110]
	mov r8, #0xff
_023128D0:
	bl rand
	smull r1, r2, r4, r0
	add r3, r6, r5
	add r5, r5, #1
	add r2, r0, r2
	mov r1, r0, lsr #0x1f
	add r2, r1, r2, asr #7
	smull r1, r2, r8, r2
	sub r2, r0, r1
	strb r2, [r3, #0x84]
	cmp r5, #4
	blt _023128D0
	mov r2, #0
	mvn r1, #0
_02312908:
	add r0, r6, r2, lsl #2
	add r2, r2, #1
	str r1, [r0, #0xd8]
	cmp r2, #0xa
	blt _02312908
	mov r1, #0
	add r0, r6, #0x114
	mov r2, #0xc80
	str r1, [r6, #0x100]
	bl memset
	bl enum_local_ips
	ldr r0, [sp, #0x5c]
	cmp r0, #0
	beq _02312980
	ldr r0, _023129A4 ; =ov00_023293B4
	ldrsb r4, [r0]
	cmp r4, #0
	bne _02312960
	ldr r1, _023129A8 ; =ov00_0231CD20
	add r0, sp, #0
	mov r2, r7
	bl OS_SPrintf
_02312960:
	cmp r4, #0
	ldrne r0, _023129A4 ; =ov00_023293B4
	ldr r1, _023129AC ; =0x00006CFC
	addeq r0, sp, #0
	add r2, r6, #0xcc
	mov r3, #0
	bl get_sockaddrin__02313638
	b _02312984
_02312980:
	mov r0, #1
_02312984:
	cmp r0, #0
	moveq r0, #3
	movne r0, #0
	add sp, sp, #0x40
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02312998: .word ov00_0231BF8C
_0231299C: .word 0x00000D94
_023129A0: .word 0x80808081
_023129A4: .word ov00_023293B4
_023129A8: .word ov00_0231CD20
_023129AC: .word 0x00006CFC
	arm_func_end qr2_init_socketA

	arm_func_start qr2_register_natneg_callback
qr2_register_natneg_callback: ; 0x023129B0
	cmp r0, #0
	ldreq r0, _023129C4 ; =ov00_0231BF88
	ldreq r0, [r0]
	str r1, [r0, #0xa0]
	bx lr
	.align 2, 0
_023129C4: .word ov00_0231BF88
	arm_func_end qr2_register_natneg_callback

	arm_func_start qr2_register_clientmessage_callback
qr2_register_clientmessage_callback: ; 0x023129C8
	cmp r0, #0
	ldreq r0, _023129DC ; =ov00_0231BF88
	ldreq r0, [r0]
	str r1, [r0, #0xa4]
	bx lr
	.align 2, 0
_023129DC: .word ov00_0231BF88
	arm_func_end qr2_register_clientmessage_callback

	arm_func_start qr2_register_publicaddress_callback
qr2_register_publicaddress_callback: ; 0x023129E0
	cmp r0, #0
	ldreq r0, _023129F4 ; =ov00_0231BF88
	ldreq r0, [r0]
	str r1, [r0, #0xa8]
	bx lr
	.align 2, 0
_023129F4: .word ov00_0231BF88
	arm_func_end qr2_register_publicaddress_callback

	arm_func_start qr2_think
qr2_think: ; 0x023129F8
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldreq r0, _02312A30 ; =ov00_0231BF88
	ldreq r4, [r0]
	ldr r0, [r4, #0xbc]
	cmp r0, #0
	beq _02312A1C
	mov r0, r4
	bl qr2_check_send_heartbeat
_02312A1C:
	mov r0, r4
	bl qr2_check_queries
	mov r0, r4
	bl qr2_expire_ip_verify
	ldmia sp!, {r4, pc}
	.align 2, 0
_02312A30: .word ov00_0231BF88
	arm_func_end qr2_think

	arm_func_start qr2_check_queries
qr2_check_queries: ; 0x02312A34
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	mov r1, #8
	mov sl, r0
	str r1, [sp, #8]
	ldr r0, [sl, #0xc4]
	cmp r0, #0
	addeq sp, sp, #0x14
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sl]
	bl CanReceiveOnSocket
	cmp r0, #0
	addeq sp, sp, #0x14
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r5, #0
	ldr r7, _02312ADC ; =ov00_023293F4
	add sb, sp, #0xc
	add r8, sp, #8
	mov r6, #0xff
	mov fp, r5
	mvn r4, #0
_02312A88:
	str sb, [sp]
	str r8, [sp, #4]
	ldr r0, [sl]
	mov r1, r7
	mov r2, r6
	mov r3, fp
	bl recvfrom
	mov r2, r0
	cmp r2, r4
	beq _02312AC4
	mov r0, sl
	mov r1, r7
	mov r3, sb
	strb r5, [r7, r2]
	bl qr2_parse_queryA
_02312AC4:
	ldr r0, [sl]
	bl CanReceiveOnSocket
	cmp r0, #0
	bne _02312A88
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02312ADC: .word ov00_023293F4
	arm_func_end qr2_check_queries

	arm_func_start qr2_check_send_heartbeat
qr2_check_send_heartbeat: ; 0x02312AE0
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl current_time
	ldr r2, [r4]
	mvn r1, #0
	cmp r2, r1
	ldmeqia sp!, {r4, pc}
	ldr r3, [r4, #0xb8]
	cmp r3, #0
	ble _02312B60
	ldr r2, [r4, #0xac]
	ldr r1, _02312BE4 ; =0x00002710
	sub r2, r0, r2
	cmp r2, r1
	bls _02312B60
	cmp r3, #4
	blt _02312B44
	mov r0, #0
	str r0, [r4, #0xb8]
	ldr r2, [r4, #0x10c]
	ldr r3, [r4, #0x9c]
	ldr r1, _02312BE8 ; =ov00_0231CD40
	mov r0, #5
	blx r3
	ldmia sp!, {r4, pc}
_02312B44:
	mov r0, r4
	mov r1, #3
	bl send_heartbeat
	ldr r0, [r4, #0xb8]
	add r0, r0, #1
	str r0, [r4, #0xb8]
	b _02312BC0
_02312B60:
	ldr r1, [r4, #0xb4]
	cmp r1, #0
	beq _02312B90
	ldr r2, [r4, #0xac]
	ldr r1, _02312BE4 ; =0x00002710
	sub r2, r0, r2
	cmp r2, r1
	bls _02312B90
	mov r0, r4
	mov r1, #1
	bl send_heartbeat
	b _02312BC0
_02312B90:
	ldr r3, [r4, #0xac]
	ldr r1, _02312BEC ; =0x0000EA60
	sub r2, r0, r3
	cmp r2, r1
	bhi _02312BB4
	cmp r3, #0
	beq _02312BB4
	cmp r0, r3
	bhs _02312BC0
_02312BB4:
	mov r0, r4
	mov r1, #0
	bl send_heartbeat
_02312BC0:
	bl current_time
	ldr r2, [r4, #0xb0]
	ldr r1, _02312BF0 ; =0x00004E20
	sub r0, r0, r2
	cmp r0, r1
	ldmlsia sp!, {r4, pc}
	mov r0, r4
	bl send_keepalive
	ldmia sp!, {r4, pc}
	.align 2, 0
_02312BE4: .word 0x00002710
_02312BE8: .word ov00_0231CD40
_02312BEC: .word 0x0000EA60
_02312BF0: .word 0x00004E20
	arm_func_end qr2_check_send_heartbeat

	arm_func_start qr2_send_statechanged
qr2_send_statechanged: ; 0x02312BF4
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldreq r0, _02312C48 ; =ov00_0231BF88
	ldreq r4, [r0]
	ldr r0, [r4, #0xbc]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	bl current_time
	ldr r2, [r4, #0xac]
	ldr r1, _02312C4C ; =0x00002710
	sub r0, r0, r2
	cmp r0, r1
	movlo r0, #1
	strlo r0, [r4, #0xb4]
	ldmloia sp!, {r4, pc}
	mov r0, r4
	mov r1, #1
	bl send_heartbeat
	mov r0, #0
	str r0, [r4, #0xb4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_02312C48: .word ov00_0231BF88
_02312C4C: .word 0x00002710
	arm_func_end qr2_send_statechanged

	arm_func_start qr2_shutdown
qr2_shutdown: ; 0x02312C50
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldreq r0, _02312CCC ; =ov00_0231BF88
	ldreq r4, [r0]
	ldr r0, [r4, #0xbc]
	cmp r0, #0
	beq _02312C78
	mov r0, r4
	mov r1, #2
	bl send_heartbeat
_02312C78:
	ldr r0, [r4]
	mvn r1, #0
	cmp r0, r1
	ldrne r1, [r4, #0xc4]
	cmpne r1, #0
	beq _02312C94
	bl closesocket
_02312C94:
	mvn r0, #0
	str r0, [r4]
	mov r0, #0
	str r0, [r4, #0xac]
	ldr r0, [r4, #0xc4]
	cmp r0, #0
	beq _02312CB4
	bl SocketShutDown
_02312CB4:
	ldr r0, _02312CD0 ; =ov00_0231BF8C
	cmp r4, r0
	ldmeqia sp!, {r4, pc}
	mov r0, r4
	bl gsifree
	ldmia sp!, {r4, pc}
	.align 2, 0
_02312CCC: .word ov00_0231BF88
_02312CD0: .word ov00_0231BF8C
	arm_func_end qr2_shutdown

	arm_func_start qr2_keybuffer_add
qr2_keybuffer_add: ; 0x02312CD4
	ldr r3, [r0, #0x100]
	cmp r3, #0xfe
	movge r0, #0
	bxge lr
	cmp r1, #1
	blt _02312CF4
	cmp r1, #0xfe
	ble _02312CFC
_02312CF4:
	mov r0, #0
	bx lr
_02312CFC:
	add r2, r3, #1
	str r2, [r0, #0x100]
	strb r1, [r0, r3]
	mov r0, #1
	bx lr
	arm_func_end qr2_keybuffer_add

	arm_func_start qr2_buffer_add_int
qr2_buffer_add_int: ; 0x02312D10
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x14
	mov r2, r1
	mov r4, r0
	ldr r1, _02312D40 ; =ov00_0231CD78
	add r0, sp, #0
	bl OS_SPrintf
	add r1, sp, #0
	mov r0, r4
	bl qr2_buffer_addA
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_02312D40: .word ov00_0231CD78
	arm_func_end qr2_buffer_add_int

	arm_func_start qr2_buffer_addA
qr2_buffer_addA: ; 0x02312D44
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	mov r4, r0
	mov r0, r6
	bl strlen
	ldr r3, [r4, #0x578]
	ldr r1, _02312DAC ; =0x00000578
	add r5, r0, #1
	sub r0, r1, r3
	cmp r5, r0
	movgt r5, r0
	cmp r5, #0
	movle r0, #0
	ldmleia sp!, {r4, r5, r6, pc}
	mov r1, r6
	mov r2, r5
	add r0, r4, r3
	bl memcpy
	ldr r0, [r4, #0x578]
	mov r1, #0
	add r0, r0, r5
	str r0, [r4, #0x578]
	sub r0, r0, #1
	strb r1, [r4, r0]
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02312DAC: .word 0x00000578
	arm_func_end qr2_buffer_addA

	arm_func_start enum_local_ips
enum_local_ips: ; 0x02312DB0
	stmdb sp!, {r4, r5, r6, lr}
	bl getlocalhost
	cmp r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r1, _02312E1C ; =ov00_0232939C
	mov r6, #0
	ldr ip, _02312E20 ; =ov00_023293A0
	str r6, [r1]
_02312DD0:
	ldr r2, [r0, #0xc]
	mov r5, r6, lsl #2
	ldr r4, [r2, r6, lsl #2]
	cmp r4, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldrb r3, [r4]
	ldrb r2, [r4, #1]
	add r6, r6, #1
	add lr, ip, r5
	strb r3, [ip, r5]
	strb r2, [lr, #1]
	ldrb r3, [r4, #2]
	ldrb r2, [r4, #3]
	cmp r6, #5
	strb r3, [lr, #2]
	strb r2, [lr, #3]
	str r6, [r1]
	blt _02312DD0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02312E1C: .word ov00_0232939C
_02312E20: .word ov00_023293A0
	arm_func_end enum_local_ips

	arm_func_start get_sockaddrin__02313638
get_sockaddrin__02313638: ; 0x02312E24
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	mov r4, r1, asr #8
	mov r1, r1, lsl #8
	mov r6, r2
	mov r5, #2
	and r2, r4, #0xff
	and r1, r1, #0xff00
	strb r5, [r6, #1]
	orr r1, r2, r1
	strh r1, [r6, #2]
	mov r4, #0
	movs r7, r0
	mov r5, r3
	streq r4, [r6, #4]
	beq _02312E70
	bl inet_addr
	str r0, [r6, #4]
_02312E70:
	ldr r1, [r6, #4]
	mvn r0, #0
	cmp r1, r0
	bne _02312EB8
	ldr r1, _02312EC8 ; =ov00_0231CD7C
	mov r0, r7
	bl strcmp
	cmp r0, #0
	beq _02312EB8
	mov r0, r7
	bl SOC_GetHostByName
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r4, #0xc]
	ldr r0, [r0]
	ldr r0, [r0]
	str r0, [r6, #4]
_02312EB8:
	cmp r5, #0
	strne r4, [r5]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02312EC8: .word ov00_0231CD7C
	arm_func_end get_sockaddrin__02313638

	arm_func_start swap_byte_qr2
swap_byte_qr2: ; 0x02312ECC
	ldrb r3, [r0]
	ldrb r2, [r1]
	strb r2, [r0]
	strb r3, [r1]
	bx lr
	arm_func_end swap_byte_qr2

	arm_func_start encode_ct
encode_ct: ; 0x02312EE0
	cmp r0, #0x1a
	addlo r0, r0, #0x41
	andlo r0, r0, #0xff
	bxlo lr
	cmp r0, #0x34
	addlo r0, r0, #0x47
	andlo r0, r0, #0xff
	bxlo lr
	cmp r0, #0x3e
	sublo r0, r0, #4
	andlo r0, r0, #0xff
	bxlo lr
	moveq r0, #0x2b
	bxeq lr
	cmp r0, #0x3f
	moveq r0, #0x2f
	movne r0, #0
	bx lr
	arm_func_end encode_ct

	arm_func_start gs_encode
gs_encode: ; 0x02312F28
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #8
	mov r7, r1
	mov r8, r0
	mov r6, r2
	cmp r7, #0
	mov r4, #0
	ble _02312FDC
_02312F48:
	mov r2, #0
	add r3, sp, #4
	mov r0, r2
_02312F54:
	cmp r4, r7
	ldrltb r1, [r8], #1
	add r2, r2, #1
	add r4, r4, #1
	strltb r1, [r3]
	strgeb r0, [r3]
	cmp r2, #2
	add r3, r3, #1
	ble _02312F54
	ldrb r0, [sp, #4]
	ldrb r5, [sp, #5]
	ldrb r2, [sp, #6]
	mov r3, r0, lsl #0x1e
	mov r1, r5, asr #4
	add ip, r1, r3, lsr #26
	and r1, r2, #0x3f
	mov r3, r5, lsl #0x1c
	mov r2, r2, asr #6
	mov r0, r0, asr #2
	add r2, r2, r3, lsr #26
	add r5, sp, #0
	strb r0, [sp]
	strb ip, [sp, #1]
	strb r2, [sp, #2]
	strb r1, [sp, #3]
	mov sb, #0
_02312FBC:
	ldrb r0, [r5], #1
	bl encode_ct
	add sb, sb, #1
	cmp sb, #3
	strb r0, [r6], #1
	ble _02312FBC
	cmp r4, r7
	blt _02312F48
_02312FDC:
	mov r0, #0
	strb r0, [r6]
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end gs_encode

	arm_func_start gs_encrypt
gs_encrypt: ; 0x02312FEC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x104
	str r1, [sp]
	add r4, sp, #4
	mov sl, r0
	mov sb, r2
	mov r8, r3
	mov r1, #0
_0231300C:
	add r0, r1, #1
	mov r0, r0, lsl #0x10
	strb r1, [r4], #1
	mov r1, r0, asr #0x10
	cmp r1, #0x100
	blt _0231300C
	mov r4, #0
	add r6, sp, #4
	mov r5, r4
	mov r7, r4
	mov fp, r6
_02313038:
	ldrb r3, [r6]
	ldrb r2, [sl, r4]
	ldr r1, [sp]
	add r0, r4, #1
	add r2, r3, r2
	add r2, r5, r2
	mov r3, r2, lsr #0x1f
	rsb r2, r3, r2, lsl #24
	add r2, r3, r2, ror #24
	and r5, r2, #0xff
	bl _s32_div_f
	and r4, r1, #0xff
	mov r0, r6
	add r1, fp, r5
	bl swap_byte_qr2
	add r0, r7, #1
	mov r0, r0, lsl #0x10
	mov r7, r0, asr #0x10
	cmp r7, #0x100
	add r6, r6, #1
	blt _02313038
	mov r6, #0
	cmp r8, #0
	mov r7, r6
	mov r5, r6
	addle sp, sp, #0x104
	ldmleia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r4, sp, #4
_023130A8:
	ldrb r0, [sb, r5]
	add r0, r6, r0
	add r0, r0, #1
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #24
	add r0, r1, r0, ror #24
	and r6, r0, #0xff
	ldrb r1, [r4, r6]
	add r0, r4, r6
	add r1, r1, r7
	mov r2, r1, lsr #0x1f
	rsb r1, r2, r1, lsl #24
	add r1, r2, r1, ror #24
	and r7, r1, #0xff
	add r1, r4, r7
	bl swap_byte_qr2
	ldrb r3, [r4, r6]
	ldrb r1, [r4, r7]
	add r0, r5, #1
	mov r2, r0, lsl #0x10
	add r0, r3, r1
	mov r1, r0, lsr #0x1f
	rsb r0, r1, r0, lsl #24
	add r0, r1, r0, ror #24
	and r0, r0, #0xff
	ldrb r1, [sb, r5]
	ldrb r0, [r4, r0]
	cmp r8, r2, asr #16
	eor r0, r1, r0
	strb r0, [sb, r5]
	mov r5, r2, asr #0x10
	bgt _023130A8
	add sp, sp, #0x104
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end gs_encrypt

	arm_func_start qr_add_packet_header
qr_add_packet_header: ; 0x02313130
	strb r1, [r0]
	ldrb ip, [r2]
	ldrb r3, [r2, #1]
	mov r1, #5
	strb ip, [r0, #1]
	strb r3, [r0, #2]
	ldrb r3, [r2, #2]
	ldrb r2, [r2, #3]
	strb r3, [r0, #3]
	strb r2, [r0, #4]
	str r1, [r0, #0x578]
	bx lr
	arm_func_end qr_add_packet_header

	arm_func_start compute_challenge_response
compute_challenge_response: ; 0x02313160
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x44
	mov r5, r3
	cmp r5, #1
	mov r6, r0
	mov r4, r1
	addlt sp, sp, #0x44
	ldmltia sp!, {r3, r4, r5, r6, pc}
	cmp r5, #0x41
	addgt sp, sp, #0x44
	ldmgtia sp!, {r3, r4, r5, r6, pc}
	sub r0, r5, #1
	ldrsb r0, [r2, r0]
	cmp r0, #0
	addne sp, sp, #0x44
	ldmneia sp!, {r3, r4, r5, r6, pc}
	add r0, sp, #0
	mov r1, r2
	bl strcpy
	add r0, r6, #0x44
	bl strlen
	mov r1, r0
	add r2, sp, #0
	add r0, r6, #0x44
	sub r3, r5, #1
	bl gs_encrypt
	ldr r2, [r4, #0x578]
	sub r1, r5, #1
	add r0, sp, #0
	add r2, r4, r2
	bl gs_encode
	ldr r0, [r4, #0x578]
	add r0, r4, r0
	bl strlen
	ldr r1, [r4, #0x578]
	add r0, r0, #1
	add r0, r1, r0
	str r0, [r4, #0x578]
	add sp, sp, #0x44
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end compute_challenge_response

	arm_func_start handle_public_address
handle_public_address: ; 0x02313200
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	mov r4, r0
	mov r0, r1
	ldr r1, _023132AC ; =ov00_0231CD8C
	add r2, sp, #4
	add r3, sp, #0
	bl STD_TSScanf
	ldr r0, [sp, #4]
	ldr lr, [sp]
	mov r2, r0, lsr #0x18
	mov r1, r0, lsr #8
	mov r3, r0, lsl #8
	mov ip, r0, lsl #0x18
	and r2, r2, #0xff
	and r1, r1, #0xff00
	orr r1, r2, r1
	and r3, r3, #0xff0000
	mov r0, lr, lsl #0x10
	and r2, ip, #0xff000000
	orr r1, r3, r1
	orrs r2, r2, r1
	mov r1, r0, lsr #0x10
	str r2, [sp, #4]
	cmpne r1, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #0x104]
	cmp r0, r2
	addeq r0, r4, #0x100
	ldreqh r0, [r0, #8]
	cmpeq r0, r1
	addeq sp, sp, #8
	ldmeqia sp!, {r4, pc}
	str r2, [r4, #0x104]
	add r0, r4, #0x100
	strh r1, [r0, #8]
	ldr r0, [sp, #4]
	ldr r2, [r4, #0x10c]
	ldr r3, [r4, #0xa8]
	blx r3
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_023132AC: .word ov00_0231CD8C
	arm_func_end handle_public_address

	arm_func_start qr_build_partial_query_reply
qr_build_partial_query_reply: ; 0x023132B0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x10c
	movs fp, r3
	mov r3, #0
	ldr r7, [sp, #0x130]
	str r3, [sp, #0x108]
	mov sl, r0
	mov sb, r1
	mov r8, r2
	addeq sp, sp, #0x10c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	sub r0, r8, #1
	cmp r0, #1
	bhi _02313360
	ldr r1, [sb, #0x578]
	ldr r0, _02313504 ; =0x00000578
	sub r0, r0, r1
	cmp r0, #2
	addlo sp, sp, #0x10c
	ldmloia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sl, #0x10c]
	ldr r2, [sl, #0x98]
	mov r0, r8
	blx r2
	str r0, [sp]
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp, #4]
	add r0, sp, #4
	ldrb r1, [r0]
	ldr r2, [sb, #0x578]
	ldrb r0, [r0, #1]
	add r3, sb, r2
	strb r1, [sb, r2]
	strb r0, [r3, #1]
	ldr r0, [sb, #0x578]
	add r0, r0, #2
	str r0, [sb, #0x578]
	b _02313368
_02313360:
	mov r0, #1
	str r0, [sp]
_02313368:
	cmp fp, #0xff
	bne _02313440
	ldr r2, [sl, #0x10c]
	ldr r3, [sl, #0x94]
	add r1, sp, #8
	mov r0, r8
	blx r3
	ldr r0, [sp, #0x108]
	mov r5, #0
	cmp r0, #0
	ble _02313404
	ldr fp, _02313508 ; =ov00_0231CD98
	ldr r4, _0231350C ; =qr2_registered_key_list
	add r7, sp, #8
_023133A0:
	ldrb r0, [r7]
	ldr r1, [r4, r0, lsl #2]
	mov r0, sb
	cmp r1, #0
	moveq r1, fp
	bl qr2_buffer_addA
	cmp r8, #0
	bne _023133F0
	ldrb r0, [r7]
	ldr r2, [sl, #0x10c]
	ldr r3, [sl, #0x88]
	mov r1, sb
	ldr r6, [sb, #0x578]
	blx r3
	ldr r0, [sb, #0x578]
	cmp r6, r0
	bne _023133F0
	ldr r1, _02313510 ; =ov00_0231CDA0
	mov r0, sb
	bl qr2_buffer_addA
_023133F0:
	ldr r0, [sp, #0x108]
	add r5, r5, #1
	cmp r5, r0
	add r7, r7, #1
	blt _023133A0
_02313404:
	ldr r1, [sb, #0x578]
	ldr r0, _02313504 ; =0x00000578
	sub r0, r0, r1
	cmp r0, #1
	addlt sp, sp, #0x10c
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, r1, #1
	str r0, [sb, #0x578]
	mov r0, #0
	strb r0, [sb, r1]
	ldr fp, [sp, #0x108]
	cmp r8, #0
	add r7, sp, #8
	addeq sp, sp, #0x10c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02313440:
	ldr r0, [sp]
	mov r4, #0
	cmp r0, #0
	addle sp, sp, #0x10c
	ldmleia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02313454:
	mov r5, #0
	cmp fp, #0
	ble _023134EC
_02313460:
	cmp r8, #0
	ldr r6, [sb, #0x578]
	bne _02313484
	ldrb r0, [r7, r5]
	ldr r2, [sl, #0x10c]
	ldr r3, [sl, #0x88]
	mov r1, sb
	blx r3
	b _023134C8
_02313484:
	cmp r8, #1
	bne _023134A8
	ldrb r0, [r7, r5]
	ldr r3, [sl, #0x10c]
	ldr ip, [sl, #0x8c]
	mov r1, r4
	mov r2, sb
	blx ip
	b _023134C8
_023134A8:
	cmp r8, #2
	bne _023134C8
	ldrb r0, [r7, r5]
	ldr r3, [sl, #0x10c]
	ldr ip, [sl, #0x90]
	mov r1, r4
	mov r2, sb
	blx ip
_023134C8:
	ldr r0, [sb, #0x578]
	cmp r6, r0
	bne _023134E0
	ldr r1, _02313510 ; =ov00_0231CDA0
	mov r0, sb
	bl qr2_buffer_addA
_023134E0:
	add r5, r5, #1
	cmp r5, fp
	blt _02313460
_023134EC:
	ldr r0, [sp]
	add r4, r4, #1
	cmp r4, r0
	blt _02313454
	add sp, sp, #0x10c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02313504: .word 0x00000578
_02313508: .word ov00_0231CD98
_0231350C: .word qr2_registered_key_list
_02313510: .word ov00_0231CDA0
	arm_func_end qr_build_partial_query_reply

	arm_func_start qr_build_query_reply
qr_build_query_reply: ; 0x02313514
	stmdb sp!, {r3, r4, r5, lr}
	str r3, [sp]
	mov r3, r2
	mov r2, #0
	mov r5, r0
	mov r4, r1
	bl qr_build_partial_query_reply
	ldr ip, [sp, #0x14]
	ldr r3, [sp, #0x10]
	mov r0, r5
	mov r1, r4
	mov r2, #1
	str ip, [sp]
	bl qr_build_partial_query_reply
	ldr r0, [sp, #0x1c]
	ldr r3, [sp, #0x18]
	str r0, [sp]
	mov r0, r5
	mov r1, r4
	mov r2, #2
	bl qr_build_partial_query_reply
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end qr_build_query_reply

	arm_func_start qr_build_split_query_reply
qr_build_split_query_reply: ; 0x0231356C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r8, r2
	ldr r2, [r8]
	mov sl, r0
	cmp r2, #3
	mov sb, r1
	movge r0, #0
	ldmgeia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sb, #0x578]
	ldr r0, _02313814 ; =0x00000578
	sub r0, r0, r1
	cmp r0, #0x20
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _02313818 ; =ov00_0231CDA4
	mov r0, sb
	bl qr2_buffer_addA
	ldr r0, [sb, #0x578]
	str r0, [sp]
	add r0, r0, #1
	str r0, [sb, #0x578]
	ldr r1, [r8, #4]
	add r0, r1, #1
	str r0, [r8, #4]
	ldr r0, [sp]
	strb r1, [sb, r0]
	ldr r0, [r8]
	cmp r0, #3
	bge _023137F8
_023135E0:
	ldr r0, [r8, #0x114]
	cmp r0, #0
	bne _02313600
	ldr r0, [r8]
	ldr r2, [sl, #0x10c]
	ldr r3, [sl, #0x94]
	add r1, r8, #0x14
	blx r3
_02313600:
	ldr r0, [r8, #0xc]
	cmp r0, #0
	bne _02313628
	ldr r0, [r8]
	cmp r0, #0
	beq _02313628
	ldr r1, [sl, #0x10c]
	ldr r2, [sl, #0x98]
	blx r2
	str r0, [r8, #0xc]
_02313628:
	ldr r1, [sb, #0x578]
	ldr r4, _02313814 ; =0x00000578
	sub r0, r4, r1
	cmp r0, #0x64
	movlt r0, #1
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, r1, #1
	str r0, [sb, #0x578]
	ldr r0, [r8]
	strb r0, [sb, r1]
	ldr r1, [r8, #8]
	ldr r0, [r8, #0x114]
	cmp r1, r0
	bge _023137A8
	mov r5, #0
	ldr r6, _0231381C ; =qr2_registered_key_list
	mov fp, r5
_0231366C:
	add r0, r8, r1
	ldrb r7, [r0, #0x14]
	mov r0, sb
	ldr r1, [r6, r7, lsl #2]
	bl qr2_buffer_addA
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r8]
	cmp r0, #0
	bne _023136C4
	ldr r2, [sl, #0x10c]
	ldr r3, [sl, #0x88]
	mov r0, r7
	mov r1, sb
	blx r3
	ldr r0, [sb, #0x578]
	sub r0, r4, r0
	cmp r0, #1
	bge _02313788
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023136C4:
	ldr r1, [sb, #0x578]
	sub r0, r4, r1
	cmp r0, #1
	movlt r0, #1
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r1
	add r0, r0, #1
	str r0, [sb, #0x578]
	ldr r0, [r8, #0x10]
	strb r0, [sb, r1]
	ldr r1, [r8, #0x10]
	ldr r0, [r8, #0xc]
	cmp r1, r0
	bge _02313768
_023136FC:
	ldr r0, [r8]
	cmp r0, #1
	bne _02313720
	ldr r3, [sl, #0x10c]
	ldr ip, [sl, #0x8c]
	mov r0, r7
	mov r2, sb
	blx ip
	b _0231373C
_02313720:
	cmp r0, #2
	bne _0231373C
	ldr r3, [sl, #0x10c]
	ldr ip, [sl, #0x90]
	mov r0, r7
	mov r2, sb
	blx ip
_0231373C:
	ldr r0, [sb, #0x578]
	sub r0, r4, r0
	cmp r0, #1
	movlt r0, #1
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r8, #0x10]
	add r1, r0, #1
	str r1, [r8, #0x10]
	ldr r0, [r8, #0xc]
	cmp r1, r0
	blt _023136FC
_02313768:
	ldr r1, [sb, #0x578]
	sub r0, r4, r1
	cmp r0, #0
	ble _02313788
	mov r0, r1
	add r0, r0, #1
	str r0, [sb, #0x578]
	strb r5, [sb, r1]
_02313788:
	ldr r0, [r8, #8]
	add r0, r0, #1
	str r0, [r8, #8]
	str fp, [r8, #0x10]
	ldr r1, [r8, #8]
	ldr r0, [r8, #0x114]
	cmp r1, r0
	blt _0231366C
_023137A8:
	ldr r1, [sb, #0x578]
	ldr r0, _02313814 ; =0x00000578
	sub r0, r0, r1
	cmp r0, #0
	ble _023137CC
	add r0, r1, #1
	str r0, [sb, #0x578]
	mov r0, #0
	strb r0, [sb, r1]
_023137CC:
	ldr r1, [r8]
	mov r0, #0
	add r1, r1, #1
	str r1, [r8]
	str r0, [r8, #8]
	str r0, [r8, #0xc]
	str r0, [r8, #0x10]
	str r0, [r8, #0x114]
	ldr r0, [r8]
	cmp r0, #3
	blt _023135E0
_023137F8:
	ldr r0, [sp]
	ldrb r1, [sb, r0]
	mov r0, #1
	orr r2, r1, #0x80
	ldr r1, [sp]
	strb r2, [sb, r1]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02313814: .word 0x00000578
_02313818: .word ov00_0231CDA4
_0231381C: .word qr2_registered_key_list
	arm_func_end qr_build_split_query_reply

	arm_func_start qr_process_query
qr_process_query: ; 0x02313820
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x128
	mov ip, #0
	ldr r4, [sp, #0x148]
	cmp r3, #3
	mov r6, r0
	mov r5, r1
	mov r7, ip
	mov r8, ip
	addlt sp, sp, #0x128
	mov lr, ip
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldrb sb, [r2], #1
	sub r3, r3, #1
	cmp sb, #0
	cmpne sb, #0xff
	movne r7, r2
	subne r3, r3, sb
	addne r2, r2, sb
	cmp r3, #2
	addlt sp, sp, #0x128
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldrb r1, [r2], #1
	sub r3, r3, #1
	cmp r1, #0
	cmpne r1, #0xff
	movne lr, r2
	subne r3, r3, r1
	addne r2, r2, r1
	cmp r3, #1
	addlt sp, sp, #0x128
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldrb sl, [r2], #1
	sub r3, r3, #1
	cmp sl, #0
	cmpne sl, #0xff
	movne r8, r2
	subne r3, r3, sl
	addne r2, r2, sl
	cmp r3, #0
	addlt sp, sp, #0x128
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldrgtb ip, [r2]
	and r0, ip, #1
	cmp r0, #1
	bne _0231396C
	mov r3, #0
	add r2, sp, #0x10
	mov r0, r6
	mov r1, r5
	str r3, [sp, #0x14]
	str r3, [sp, #0x10]
	str r3, [sp, #0x18]
	str r3, [sp, #0x1c]
	str r3, [sp, #0x20]
	str r3, [sp, #0x124]
	bl qr_build_split_query_reply
	cmp r0, #1
	addne sp, sp, #0x128
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	add sl, sp, #0x10
	mov sb, #8
	mov r8, #0
	mov r7, #5
_02313920:
	stmia sp, {r4, sb}
	ldr r0, [r6]
	ldr r2, [r5, #0x578]
	mov r1, r5
	mov r3, r8
	bl sendto
	str r7, [r5, #0x578]
	ldr r0, [sp, #0x14]
	cmp r0, #7
	addgt sp, sp, #0x128
	ldmgtia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	mov r0, r6
	mov r1, r5
	mov r2, sl
	bl qr_build_split_query_reply
	cmp r0, #1
	beq _02313920
	add sp, sp, #0x128
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_0231396C:
	stmia sp, {r1, lr}
	str sl, [sp, #8]
	mov r0, r6
	mov r1, r5
	mov r2, sb
	mov r3, r7
	str r8, [sp, #0xc]
	bl qr_build_query_reply
	str r4, [sp]
	mov r0, #8
	str r0, [sp, #4]
	ldr r0, [r6]
	ldr r2, [r5, #0x578]
	mov r1, r5
	mov r3, #0
	bl sendto
	add sp, sp, #0x128
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end qr_process_query

	arm_func_start qr_process_client_message
qr_process_client_message: ; 0x023139B4
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0xc
	ldr ip, _02313AD8 ; =ov00_02318760
	mov r3, r0
	ldrb r4, [ip]
	ldrb r0, [ip, #1]
	ldrb lr, [ip, #2]
	strb r4, [sp, #4]
	strb r0, [sp, #5]
	ldrb r0, [ip, #3]
	cmp r2, #0xa
	add r6, sp, #4
	strb lr, [sp, #6]
	strb r0, [sp, #7]
	ldrb lr, [ip, #4]
	ldrb r0, [ip, #5]
	mov r5, #1
	strb lr, [sp, #8]
	strb r0, [sp, #9]
	blt _02313A30
	mov r4, #0
_02313A08:
	ldrb ip, [r6]
	ldrb r0, [r1, r4]
	cmp ip, r0
	movne r5, #0
	bne _02313A34
	add r4, r4, #1
	cmp r4, #6
	add r6, r6, #1
	blt _02313A08
	b _02313A34
_02313A30:
	mov r5, #0
_02313A34:
	cmp r5, #0
	beq _02313AB0
	ldrb r2, [r1, #6]
	ldrb r0, [r1, #7]
	add ip, sp, #0
	strb r2, [ip]
	strb r0, [ip, #1]
	ldrb r2, [r1, #8]
	ldrb r0, [r1, #9]
	strb r0, [ip, #3]
	strb r2, [ip, #2]
	ldr r2, [r3, #0xa0]
	cmp r2, #0
	addeq sp, sp, #0xc
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr lr, [sp]
	ldr r1, [r3, #0x10c]
	mov r3, lr, lsr #0x18
	mov r0, lr, lsr #8
	mov ip, lr, lsl #8
	and r3, r3, #0xff
	and r0, r0, #0xff00
	mov lr, lr, lsl #0x18
	orr r0, r3, r0
	and ip, ip, #0xff0000
	and r3, lr, #0xff000000
	orr r0, ip, r0
	orr r0, r3, r0
	blx r2
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, pc}
_02313AB0:
	ldr ip, [r3, #0xa4]
	cmp ip, #0
	addeq sp, sp, #0xc
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	mov r0, r1
	mov r1, r2
	ldr r2, [r3, #0x10c]
	blx ip
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_02313AD8: .word ov00_02318760
	arm_func_end qr_process_client_message

	arm_func_start qr_got_recent_message
qr_got_recent_message: ; 0x02313ADC
	stmdb sp!, {r4, lr}
	mov r3, #0
_02313AE4:
	add r2, r0, r3, lsl #2
	ldr r2, [r2, #0xd8]
	cmp r1, r2
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
	add r3, r3, #1
	cmp r3, #0xa
	blt _02313AE4
	ldr r2, [r0, #0x100]
	ldr ip, _02313B3C ; =0x66666667
	add lr, r2, #1
	smull r3, r4, ip, lr
	mov r2, lr, lsr #0x1f
	add r4, r2, r4, asr #2
	mov ip, #0xa
	smull r2, r3, ip, r4
	sub r4, lr, r2
	str r4, [r0, #0x100]
	add r0, r0, r4, lsl #2
	str r1, [r0, #0xd8]
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_02313B3C: .word 0x66666667
	arm_func_end qr_got_recent_message

	arm_func_start qr2_process_ip_verify
qr2_process_ip_verify: ; 0x02313B40
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc
	mov sl, r0
	mov sb, r1
	mov r5, r2
	mov r4, #0
	bl current_time
	ldrb r1, [sl, #0x110]
	mov r7, r0
	mvn r8, #0
	tst r1, #0x80
	mov r1, r4
	bne _02313B88
	mov r0, sb
	bl qr2_buffer_add_int
	add sp, sp, #0xc
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02313B88:
	ldr r0, [r5, #4]
	mov r3, r8
_02313B90:
	cmp r8, r3
	addeq r2, sl, r4, lsl #4
	ldreq r2, [r2, #0x118]
	add r6, sl, r4, lsl #4
	cmpeq r2, #0
	ldr r2, [r6, #0x118]
	moveq r8, r4
	cmp r0, r2
	bne _02313BC8
	add r2, r6, #0x100
	ldrh r6, [r5, #2]
	ldrh r2, [r2, #0x16]
	cmp r6, r2
	addeq r1, r1, #1
_02313BC8:
	add r4, r4, #1
	cmp r4, #0xc8
	blt _02313B90
	cmp r1, #5
	addgt sp, sp, #0xc
	movgt r0, #0
	ldmgtia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mvn r0, #0
	cmp r8, r0
	addeq sp, sp, #0xc
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r5]
	ldr r0, [r5, #4]
	add r2, sl, r8, lsl #4
	str r1, [r2, #0x114]
	str r0, [r2, #0x118]
	bl rand
	mov r6, r0
	bl rand
	mov r5, r0
	bl rand
	mov r4, r0
	bl rand
	mov fp, r0
	bl rand
	str r0, [sp]
	bl rand
	str r0, [sp, #4]
	bl rand
	str r0, [sp, #8]
	bl rand
	orr r6, r5, r6, lsl #16
	orr r5, fp, r4, lsl #16
	ldr r2, [sp, #4]
	ldr r1, [sp]
	add r4, sl, r8, lsl #4
	orr r3, r2, r1, lsl #16
	mov r1, r6, lsl #0x18
	and r2, r1, #0xff000000
	mov r1, r5, lsl #8
	mov r3, r3, lsr #0x18
	and r5, r3, #0xff
	ldr r3, [sp, #8]
	and r1, r1, #0xff0000
	orr r0, r0, r3, lsl #16
	mov r0, r0, lsr #8
	and r0, r0, #0xff00
	orr r0, r5, r0
	orr r0, r1, r0
	orr r0, r2, r0
	str r0, [r4, #0x11c]
	str r7, [r4, #0x120]
	ldr r1, [r4, #0x11c]
	mov r0, sb
	bl qr2_buffer_add_int
	mov r0, #1
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end qr2_process_ip_verify

	arm_func_start qr2_check_ip_verify
qr2_check_ip_verify: ; 0x02313CB4
	stmdb sp!, {r4, r5, r6, lr}
	ldr r6, [r1, #4]
	mov r5, #0
_02313CC0:
	add r4, r0, r5, lsl #4
	ldr r3, [r4, #0x118]
	cmp r6, r3
	bne _02313D00
	add r3, r4, #0x100
	ldrh lr, [r1, #2]
	ldrh ip, [r3, #0x16]
	cmp lr, ip
	ldreq ip, [r4, #0x11c]
	cmpeq r2, ip
	bne _02313D00
	mov r0, #0
	str r0, [r4, #0x118]
	strh r0, [r3, #0x16]
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
_02313D00:
	add r5, r5, #1
	cmp r5, #0xc8
	blt _02313CC0
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end qr2_check_ip_verify

	arm_func_start qr2_expire_ip_verify
qr2_expire_ip_verify: ; 0x02313D14
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, #0
	bl current_time
	mov r1, r4
_02313D28:
	add r3, r5, r4, lsl #4
	ldr r2, [r3, #0x118]
	cmp r2, #0
	beq _02313D48
	ldr r2, [r3, #0x120]
	sub r2, r0, r2
	cmp r2, #0xfa0
	strhi r1, [r3, #0x118]
_02313D48:
	add r4, r4, #1
	cmp r4, #0xc8
	blt _02313D28
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end qr2_expire_ip_verify

	arm_func_start qr2_parse_queryA
qr2_parse_queryA: ; 0x02313D58
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x18c
	sub sp, sp, #0x400
	movs r8, r0
	mov r0, #0
	str r0, [sp, #0x588]
	ldreq r0, _02314150 ; =ov00_0231BF88
	mov r7, r2
	ldreq r8, [r0]
	ldrsb r0, [r1]
	mov r6, r3
	cmp r0, #0x3b
	bne _02313DBC
	ldr r3, [r8, #0xd4]
	cmp r3, #0
	addeq sp, sp, #0x18c
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	mov r0, r1
	mov r1, r7
	mov r2, r6
	blx r3
	add sp, sp, #0x18c
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02313DBC:
	cmp r7, #7
	addlt sp, sp, #0x18c
	addlt sp, sp, #0x400
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, pc}
	and r0, r0, #0xff
	cmp r0, #0xfe
	ldreqb r0, [r1, #1]
	cmpeq r0, #0xfd
	addne sp, sp, #0x18c
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldr r0, [r8, #0xb8]
	add r4, r1, #3
	cmp r0, #0
	movgt r0, #0
	strgt r0, [r8, #0xb8]
	ldrsb sb, [r1, #2]
	add r5, r1, #7
	add r0, sp, #0x10
	mov r1, sb
	mov r2, r4
	sub r7, r7, #7
	bl qr_add_packet_header
	cmp sb, #9
	addls pc, pc, sb, lsl #2
	b _02314118
_02313E24: ; jump table
	b _02313E70 ; case 0
	b _02313F04 ; case 1
	b _02313F8C ; case 2
	b _02314118 ; case 3
	b _02313FC4 ; case 4
	b _02314118 ; case 5
	b _02314048 ; case 6
	b _02314118 ; case 7
	b _02314118 ; case 8
	b _02313E4C ; case 9
_02313E4C:
	add r1, sp, #0x10
	mov r0, r8
	mov r2, r6
	bl qr2_process_ip_verify
	cmp r0, #0
	bne _02314124
	add sp, sp, #0x18c
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02313E70:
	ldrb r0, [r8, #0x110]
	and r0, r0, #0x80
	cmp r0, #0x80
	bne _02313EE0
	cmp r7, #4
	addlt sp, sp, #0x18c
	addlt sp, sp, #0x400
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldr r4, [r5], #4
	mov r0, r8
	mov r2, r4, lsr #0x18
	mov r1, r4, lsr #8
	mov r3, r4, lsl #8
	mov r4, r4, lsl #0x18
	and r2, r2, #0xff
	and r1, r1, #0xff00
	and r3, r3, #0xff0000
	orr r1, r2, r1
	orr r2, r3, r1
	and r4, r4, #0xff000000
	mov r1, r6
	orr r2, r4, r2
	sub r7, r7, #4
	bl qr2_check_ip_verify
	cmp r0, #0
	addeq sp, sp, #0x18c
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02313EE0:
	add r1, sp, #0x10
	mov r0, r8
	mov r2, r5
	mov r3, r7
	str r6, [sp]
	bl qr_process_query
	add sp, sp, #0x18c
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02313F04:
	mov r2, #0
	str r2, [sp, #0xc]
_02313F0C:
	add r0, r8, r2
	ldrsb r1, [r4, r2]
	ldrsb r0, [r0, #0x84]
	cmp r1, r0
	addne sp, sp, #0x18c
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, pc}
	add r2, r2, #1
	str r2, [sp, #0xc]
	cmp r2, #4
	blt _02313F0C
	cmp r7, #0xf
	blt _02313F74
	add r4, r5, r7
	ldr r1, _02314154 ; =ov00_0231CDB0
	add r2, sp, #8
	sub r0, r4, #0xf
	bl STD_TSScanf
	ldr r0, [sp, #8]
	strb r0, [r8, #0x110]
	ldr r0, [r8, #0xa8]
	cmp r0, #0
	beq _02313F74
	mov r0, r8
	sub r1, r4, #0xd
	bl handle_public_address
_02313F74:
	add r1, sp, #0x10
	mov r0, r8
	mov r2, r5
	mov r3, r7
	bl compute_challenge_response
	b _02314124
_02313F8C:
	ldr r0, [sp, #0x588]
	cmp r7, #0x20
	movgt r7, #0x20
	add r3, sp, #0x10
	mov r4, #5
	mov r1, r5
	mov r2, r7
	add r0, r3, r0
	strb r4, [sp, #0x10]
	bl memcpy
	ldr r0, [sp, #0x588]
	add r0, r0, r7
	str r0, [sp, #0x588]
	b _02314124
_02313FC4:
	ldr r1, [r8, #0xb8]
	mvn r0, #0
	cmp r1, r0
	addeq sp, sp, #0x18c
	addeq sp, sp, #0x400
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	mov r2, #0
	str r2, [sp, #0xc]
_02313FE4:
	add r0, r8, r2
	ldrsb r1, [r4, r2]
	ldrsb r0, [r0, #0x84]
	cmp r1, r0
	addne sp, sp, #0x18c
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, pc}
	add r2, r2, #1
	str r2, [sp, #0xc]
	cmp r2, #4
	blt _02313FE4
	cmp r7, #2
	addlt sp, sp, #0x18c
	addlt sp, sp, #0x400
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, pc}
	mvn r0, #0
	str r0, [r8, #0xb8]
	ldrsb r0, [r5]
	ldr r2, [r8, #0x10c]
	ldr r3, [r8, #0x9c]
	add r1, r5, #1
	blx r3
	add sp, sp, #0x18c
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02314048:
	mov r2, #0
	str r2, [sp, #0xc]
_02314050:
	add r0, r8, r2
	ldrsb r1, [r4, r2]
	ldrsb r0, [r0, #0x84]
	cmp r1, r0
	addne sp, sp, #0x18c
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, pc}
	add r2, r2, #1
	str r2, [sp, #0xc]
	cmp r2, #4
	blt _02314050
	cmp r7, #4
	addlt sp, sp, #0x18c
	addlt sp, sp, #0x400
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, pc}
	mov r0, #7
	strb r0, [sp, #0x10]
	ldrb r1, [r5]
	ldrb r0, [r5, #1]
	ldr r2, [sp, #0x588]
	add r4, sp, #0x10
	strb r1, [r4, r2]
	add r4, r4, r2
	strb r0, [r4, #1]
	ldrb r2, [r5, #2]
	ldrb r1, [r5, #3]
	add r3, sp, #0xc
	mov r0, r8
	strb r2, [r4, #2]
	strb r1, [r4, #3]
	ldr r1, [sp, #0x588]
	add r1, r1, #4
	str r1, [sp, #0x588]
	ldrb r2, [r5]
	ldrb r1, [r5, #1]
	strb r2, [r3]
	strb r1, [r3, #1]
	ldrb r2, [r5, #2]
	ldrb r1, [r5, #3]
	strb r2, [r3, #2]
	strb r1, [r3, #3]
	ldr r1, [sp, #0xc]
	bl qr_got_recent_message
	cmp r0, #0
	bne _02314124
	mov r0, r8
	add r1, r5, #4
	sub r2, r7, #4
	bl qr_process_client_message
	b _02314124
_02314118:
	add sp, sp, #0x18c
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02314124:
	str r6, [sp]
	mov r0, #8
	str r0, [sp, #4]
	ldr r0, [r8]
	ldr r2, [sp, #0x588]
	add r1, sp, #0x10
	mov r3, #0
	bl sendto
	add sp, sp, #0x18c
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_02314150: .word ov00_0231BF88
_02314154: .word ov00_0231CDB0
	arm_func_end qr2_parse_queryA

	arm_func_start send_keepalive
send_keepalive: ; 0x02314158
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x184
	sub sp, sp, #0x400
	mov r4, r0
	mov r3, #0
	add r0, sp, #8
	add r2, r4, #0x84
	mov r1, #8
	str r3, [sp, #0x580]
	bl qr_add_packet_header
	add r0, r4, #0xcc
	str r0, [sp]
	mov r0, #8
	str r0, [sp, #4]
	ldr r0, [r4]
	ldr r2, [sp, #0x580]
	add r1, sp, #8
	mov r3, #0
	bl sendto
	bl current_time
	str r0, [r4, #0xb0]
	add sp, sp, #0x184
	add sp, sp, #0x400
	ldmia sp!, {r3, r4, pc}
	arm_func_end send_keepalive

	arm_func_start send_heartbeat
send_heartbeat: ; 0x023141B8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x31c
	sub sp, sp, #0x800
	mov sl, r0
	mov sb, r1
	mov r3, #0
	add r0, sp, #0x5a0
	add r2, sl, #0x84
	mov r1, #3
	str r3, [sp, #0xb18]
	bl qr_add_packet_header
	ldr r4, _0231440C ; =ov00_0232939C
	mov r8, #0
	ldr r0, [r4]
	cmp r0, #0
	ble _02314248
	ldr fp, _02314410 ; =ov00_0231CDB8
	ldr r5, _02314414 ; =ov00_023293A0
	add r7, sp, #0x10
	add r6, sp, #0x5a0
_02314208:
	mov r0, r7
	mov r1, fp
	mov r2, r8
	bl OS_SPrintf
	mov r0, r6
	mov r1, r7
	bl qr2_buffer_addA
	ldr r0, [r5, r8, lsl #2]
	bl SOC_InetNtoA
	mov r1, r0
	mov r0, r6
	bl qr2_buffer_addA
	add r8, r8, #1
	ldr r0, [r4]
	cmp r8, r0
	blt _02314208
_02314248:
	ldr r1, _02314418 ; =ov00_0231CDC4
	add r0, sp, #0x5a0
	bl qr2_buffer_addA
	ldr r1, [sl, #0xc0]
	add r0, sp, #0x5a0
	bl qr2_buffer_add_int
	ldr r1, _0231441C ; =ov00_0231CDD0
	add r0, sp, #0x5a0
	bl qr2_buffer_addA
	ldr r0, [sl, #0xc8]
	cmp r0, #0
	ldrne r1, _02314420 ; =ov00_0231CDD8
	add r0, sp, #0x5a0
	ldreq r1, _02314424 ; =ov00_0231CDDC
	bl qr2_buffer_addA
	cmp sb, #0
	beq _023142A4
	ldr r1, _02314428 ; =ov00_0231CDE0
	add r0, sp, #0x5a0
	bl qr2_buffer_addA
	add r0, sp, #0x5a0
	mov r1, sb
	bl qr2_buffer_add_int
_023142A4:
	ldr r1, _0231442C ; =ov00_0231CDF0
	add r0, sp, #0x5a0
	bl qr2_buffer_addA
	add r0, sp, #0x5a0
	add r1, sl, #4
	bl qr2_buffer_addA
	ldr r0, [sl, #0xa8]
	cmp r0, #0
	beq _023142FC
	ldr r1, _02314430 ; =ov00_0231CDFC
	add r0, sp, #0x5a0
	bl qr2_buffer_addA
	ldr r1, [sl, #0x104]
	add r0, sp, #0x5a0
	bl qr2_buffer_add_int
	ldr r1, _02314434 ; =ov00_0231CE08
	add r0, sp, #0x5a0
	bl qr2_buffer_addA
	add r0, sl, #0x100
	ldrh r1, [r0, #8]
	add r0, sp, #0x5a0
	bl qr2_buffer_add_int
_023142FC:
	cmp sb, #2
	beq _0231439C
	ldr r2, [sp, #0xb18]
	add r0, sp, #0x24
	add r1, sp, #0x5a0
	bl memcpy
	ldr r0, [sp, #0xb18]
	mov r2, #0xff
	str r0, [sp, #0x59c]
	str r2, [sp]
	mov r3, #0
	str r3, [sp, #4]
	str r2, [sp, #8]
	add r1, sp, #0x24
	mov r0, sl
	str r3, [sp, #0xc]
	bl qr_build_query_reply
	ldr r1, [sp, #0x59c]
	ldr r0, _02314438 ; =0x00000578
	sub r0, r0, r1
	cmp r0, #1
	bge _02314380
	ldr r0, [sp, #0xb18]
	mov r3, #0
	str r0, [sp, #0x59c]
	str r3, [sp]
	str r3, [sp, #4]
	str r3, [sp, #8]
	add r1, sp, #0x24
	mov r0, sl
	mov r2, #0xff
	str r3, [sp, #0xc]
	bl qr_build_query_reply
_02314380:
	ldr r2, [sp, #0x59c]
	add r0, sp, #0x5a0
	add r1, sp, #0x24
	bl memcpy
	ldr r0, [sp, #0x59c]
	str r0, [sp, #0xb18]
	b _023143C4
_0231439C:
	ldr r2, [sp, #0xb18]
	ldr r0, _02314438 ; =0x00000578
	sub r0, r0, r2
	cmp r0, #1
	blt _023143C4
	add r1, r2, #1
	str r1, [sp, #0xb18]
	add r0, sp, #0x5a0
	mov r1, #0
	strb r1, [r0, r2]
_023143C4:
	add r0, sl, #0xcc
	str r0, [sp]
	mov r0, #8
	str r0, [sp, #4]
	ldr r0, [sl]
	ldr r2, [sp, #0xb18]
	add r1, sp, #0x5a0
	mov r3, #0
	bl sendto
	bl current_time
	str r0, [sl, #0xac]
	str r0, [sl, #0xb0]
	cmp sb, #0
	movne r0, #0
	strne r0, [sl, #0xb4]
	add sp, sp, #0x31c
	add sp, sp, #0x800
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_0231440C: .word ov00_0232939C
_02314410: .word ov00_0231CDB8
_02314414: .word ov00_023293A0
_02314418: .word ov00_0231CDC4
_0231441C: .word ov00_0231CDD0
_02314420: .word ov00_0231CDD8
_02314424: .word ov00_0231CDDC
_02314428: .word ov00_0231CDE0
_0231442C: .word ov00_0231CDF0
_02314430: .word ov00_0231CDFC
_02314434: .word ov00_0231CE08
_02314438: .word 0x00000578
	arm_func_end send_heartbeat
