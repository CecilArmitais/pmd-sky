	.include "asm/macros.inc"
	.include "include/overlay_00_023141B8.inc"

	.text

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

