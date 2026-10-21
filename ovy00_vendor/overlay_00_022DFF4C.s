	.include "asm/macros.inc"
	.include "include/overlay_00_022DFF4C.inc"

	.text

	arm_func_start DWC_Auth_Base64Encode
DWC_Auth_Base64Encode: ; 0x022DFF4C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	ldr r4, _022E00CC ; =0xAAAAAAAB
	str r2, [sp]
	umull r4, r5, r1, r4
	mov r6, #3
	mov r5, r5, lsr #1
	umull r4, r5, r6, r5
	mov sl, r0
	subs r5, r1, r4
	movne r5, #4
	ldr r2, _022E00CC ; =0xAAAAAAAB
	ldr r0, [sp]
	moveq r5, #0
	cmp r0, #0
	umull r0, r4, r1, r2
	mov r4, r4, lsr #1
	addeq sp, sp, #8
	add r0, r5, r4, lsl #2
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r3, r0
	addlo sp, sp, #8
	mvnlo r0, #0
	ldmloia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r7, sl, r1
	ldr r8, [sp]
	cmp sl, r7
	beq _022E00BC
	sub fp, r2, #0x80000000
	ldr r5, _022E00D0 ; =ov00_02319350
	mov r4, fp
_022DFFC8:
	sub sb, r7, sl
	mov r0, sb, lsl #3
	smull r1, r2, r4, r0
	add r2, r2, r0, lsr #31
	mov r1, #6
	smull r2, r3, r1, r2
	subs r2, r0, r2
	smull r1, r2, fp, r0
	movne r3, #1
	moveq r3, #0
	add r2, r2, r0, lsr #31
	cmp sb, #3
	add r6, r2, r3
	movge sb, #3
	add r0, sp, #4
	mov r1, #0
	mov r2, #3
	bl MI_CpuFill8
	mov r0, sl
	add r1, sp, #4
	mov r2, sb
	bl MI_CpuCopy8
	ldrb r0, [sp, #4]
	ldr r1, [r5]
	cmp r6, #2
	mov r0, r0, asr #2
	ldrsb r0, [r1, r0]
	strb r0, [r8]
	movlt r0, #0x2a
	blt _022E005C
	ldrb r2, [sp, #4]
	ldrb r1, [sp, #5]
	ldr r0, [r5]
	mov r2, r2, lsl #4
	and r2, r2, #0x3f
	orr r1, r2, r1, asr #4
	ldrsb r0, [r0, r1]
_022E005C:
	strb r0, [r8, #1]
	cmp r6, #3
	movlt r0, #0x2a
	blt _022E0088
	ldrb r2, [sp, #5]
	ldrb r1, [sp, #6]
	ldr r0, [r5]
	mov r2, r2, lsl #2
	and r2, r2, #0x3f
	orr r1, r2, r1, asr #6
	ldrsb r0, [r0, r1]
_022E0088:
	strb r0, [r8, #2]
	cmp r6, #4
	movlt r0, #0x2a
	blt _022E00A8
	ldrb r0, [sp, #6]
	ldr r1, [r5]
	and r0, r0, #0x3f
	ldrsb r0, [r1, r0]
_022E00A8:
	add sl, sl, sb
	strb r0, [r8, #3]
	cmp sl, r7
	add r8, r8, #4
	bne _022DFFC8
_022E00BC:
	ldr r0, [sp]
	sub r0, r8, r0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022E00CC: .word 0xAAAAAAAB
_022E00D0: .word ov00_02319350
	arm_func_end DWC_Auth_Base64Encode

	arm_func_start Dwc_Auth_Base64Decode
Dwc_Auth_Base64Decode: ; 0x022E00D4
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
	arm_func_end Dwc_Auth_Base64Decode

	arm_func_start DWC_GetLastError
DWC_GetLastError: ; 0x022E023C
	cmp r0, #0
	ldrne r1, _022E0258 ; =ov00_02326D6C
	ldrne r1, [r1, #4]
	strne r1, [r0]
	ldr r0, _022E0258 ; =ov00_02326D6C
	ldr r0, [r0]
	bx lr
	.align 2, 0
_022E0258: .word ov00_02326D6C
	arm_func_end DWC_GetLastError

	arm_func_start Dwc_GetLastErrorEx
Dwc_GetLastErrorEx: ; 0x022E025C
	cmp r0, #0
	ldrne r2, _022E0354 ; =ov00_02326D6C
	ldrne r2, [r2, #4]
	strne r2, [r0]
	cmp r1, #0
	beq _022E0348
	ldr r0, _022E0354 ; =ov00_02326D6C
	ldr r0, [r0]
	cmp r0, #0x15
	addls pc, pc, r0, lsl #2
	b _022E0340
_022E0288: ; jump table
	b _022E0340 ; case 0
	b _022E0310 ; case 1
	b _022E02E0 ; case 2
	b _022E02E0 ; case 3
	b _022E02E0 ; case 4
	b _022E02E0 ; case 5
	b _022E02EC ; case 6
	b _022E02F8 ; case 7
	b _022E02E0 ; case 8
	b _022E0310 ; case 9
	b _022E0304 ; case 10
	b _022E0304 ; case 11
	b _022E0304 ; case 12
	b _022E0304 ; case 13
	b _022E031C ; case 14
	b _022E0328 ; case 15
	b _022E0334 ; case 16
	b _022E0328 ; case 17
	b _022E0334 ; case 18
	b _022E0328 ; case 19
	b _022E0334 ; case 20
	b _022E0334 ; case 21
_022E02E0:
	mov r0, #6
	str r0, [r1]
	b _022E0348
_022E02EC:
	mov r0, #3
	str r0, [r1]
	b _022E0348
_022E02F8:
	mov r0, #4
	str r0, [r1]
	b _022E0348
_022E0304:
	mov r0, #1
	str r0, [r1]
	b _022E0348
_022E0310:
	mov r0, #7
	str r0, [r1]
	b _022E0348
_022E031C:
	mov r0, #5
	str r0, [r1]
	b _022E0348
_022E0328:
	mov r0, #6
	str r0, [r1]
	b _022E0348
_022E0334:
	mov r0, #2
	str r0, [r1]
	b _022E0348
_022E0340:
	mov r0, #0
	str r0, [r1]
_022E0348:
	ldr r0, _022E0354 ; =ov00_02326D6C
	ldr r0, [r0]
	bx lr
	.align 2, 0
_022E0354: .word ov00_02326D6C
	arm_func_end Dwc_GetLastErrorEx

	arm_func_start DWC_ClearError
DWC_ClearError: ; 0x022E0358
	ldr r0, _022E0374 ; =ov00_02326D6C
	ldr r1, [r0]
	cmp r1, #9
	movne r1, #0
	strne r1, [r0]
	strne r1, [r0, #4]
	bx lr
	.align 2, 0
_022E0374: .word ov00_02326D6C
	arm_func_end DWC_ClearError

	arm_func_start DWCi_IsError
DWCi_IsError: ; 0x022E0378
	ldr r0, _022E0390 ; =ov00_02326D6C
	ldr r0, [r0]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_022E0390: .word ov00_02326D6C
	arm_func_end DWCi_IsError

	arm_func_start DWCi_SetError
DWCi_SetError: ; 0x022E0394
	ldr r2, _022E03A8 ; =ov00_02326D6C
	ldr r3, [r2]
	cmp r3, #9
	stmneia r2, {r0, r1}
	bx lr
	.align 2, 0
_022E03A8: .word ov00_02326D6C
	arm_func_end DWCi_SetError

