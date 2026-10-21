	.include "asm/macros.inc"
	.include "include/overlay_00_02313B40.inc"

	.text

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

	arm_func_start qr2_internal_is_master_only_key
qr2_internal_is_master_only_key: ; 0x0231443C
	stmdb sp!, {r4, lr}
	ldr r1, _02314480 ; =ov00_0231CF68
	mov r4, r0
	ldr r1, [r1, #0x7c]
	bl strcmp
	cmp r0, #0
	beq _02314470
	ldr r1, _02314480 ; =ov00_0231CF68
	mov r0, r4
	ldr r1, [r1, #0x80]
	bl strcmp
	cmp r0, #0
	bne _02314478
_02314470:
	mov r0, #1
	ldmia sp!, {r4, pc}
_02314478:
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_02314480: .word ov00_0231CF68
	arm_func_end qr2_internal_is_master_only_key

