	.include "asm/macros.inc"
	.include "include/overlay_00_022E00D4.inc"

	.text

	arm_func_start DWC_Auth_Base64Decode
DWC_Auth_Base64Decode: ; 0x022E00D4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	tst r1, #3
	mvnne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r5, #0
	mov ip, r5
	cmp r1, #0
	bls _022E010C
_022E00F4:
	ldrsb r4, [r0, ip]
	add ip, ip, #1
	cmp r4, #0x2a
	addne r5, r5, #6
	cmp ip, r1
	blo _022E00F4
_022E010C:
	mov ip, r5, asr #2
	add ip, r5, ip, lsr #29
	mov ip, ip, asr #3
	cmp r2, #0
	moveq r0, ip
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r3, ip
	mvnlo r0, #0
	ldmloia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r1, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r1, r2
_022E0140:
	mov r7, #0
	add r6, sp, #0
	mov r3, r7
	mov r4, #0x3f
	mov lr, #0x3e
_022E0154:
	ldrsb r5, [r0, r7]
	cmp r5, #0x41
	blt _022E0170
	cmp r5, #0x5a
	suble r5, r5, #0x41
	strleb r5, [r6]
	ble _022E01B8
_022E0170:
	cmp r5, #0x61
	blt _022E0188
	cmp r5, #0x7a
	suble r5, r5, #0x47
	strleb r5, [r6]
	ble _022E01B8
_022E0188:
	cmp r5, #0x30
	blt _022E01A0
	cmp r5, #0x39
	addle r5, r5, #4
	strleb r5, [r6]
	ble _022E01B8
_022E01A0:
	cmp r5, #0x2e
	streqb lr, [r6]
	beq _022E01B8
	cmp r5, #0x2d
	streqb r4, [r6]
	strneb r3, [r6]
_022E01B8:
	add r7, r7, #1
	cmp r7, #4
	add r6, r6, #1
	blt _022E0154
	ldrsb r4, [sp, #1]
	ldrsb lr, [sp]
	add r3, r1, #1
	mov r4, r4, asr #4
	orr r4, r4, lr, lsl #2
	sub r3, r3, r2
	strb r4, [r1]
	cmp r3, ip
	add r0, r0, #4
	bge _022E0234
	ldrsb lr, [sp, #2]
	ldrsb r4, [sp, #1]
	add r3, r1, #2
	mov lr, lr, asr #2
	orr r4, lr, r4, lsl #4
	sub r3, r3, r2
	strb r4, [r1, #1]
	cmp r3, ip
	bge _022E0234
	ldrsb lr, [sp, #2]
	ldrsb r3, [sp, #3]
	orr r3, r3, lr, lsl #6
	strb r3, [r1, #2]
	add r1, r1, #3
	sub r3, r1, r2
	cmp r3, ip
	blt _022E0140
_022E0234:
	mov r0, r3
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end DWC_Auth_Base64Decode

