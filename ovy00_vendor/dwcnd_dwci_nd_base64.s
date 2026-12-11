	.include "asm/macros.inc"
	.include "include/dwcnd_dwci_nd_base64.inc"

	.text

	arm_local_func_start getNchar
getNchar: ; 0x022EF954
	stmdb sp!, {r4, lr}
	mov r4, #0
	mov lr, r4
	cmp r2, #0
	ble _022EF994
	mov r3, r4
_022EF96C:
	ldrsb ip, [r1]
	cmp ip, #0
	streqb r3, [r0], #1
	beq _022EF988
	add r4, r4, #1
	add r1, r1, #1
	strb ip, [r0], #1
_022EF988:
	add lr, lr, #1
	cmp lr, r2
	blt _022EF96C
_022EF994:
	mov r0, r4
	ldmia sp!, {r4, pc}
	arm_func_end getNchar

	arm_local_func_start decodeChar
decodeChar: ; 0x022EF99C
	cmp r0, #0x41
	blo _022EF9B0
	cmp r0, #0x5a
	subls r0, r0, #0x41
	bxls lr
_022EF9B0:
	cmp r0, #0x61
	blo _022EF9C4
	cmp r0, #0x7a
	subls r0, r0, #0x47
	bxls lr
_022EF9C4:
	cmp r0, #0x30
	blo _022EF9D8
	cmp r0, #0x39
	addls r0, r0, #4
	bxls lr
_022EF9D8:
	cmp r0, #0x2e
	moveq r0, #0x3e
	bxeq lr
	cmp r0, #0x2d
	moveq r0, #0x3f
	mvnne r0, #0
	bx lr
	arm_func_end decodeChar

	arm_func_start DWCi_Ndi_getDecodeLenBASE64
DWCi_Ndi_getDecodeLenBASE64: ; 0x022EF9F4
	mov r0, r0, asr #2
	add r0, r0, r0, lsl #1
	bx lr
	arm_func_end DWCi_Ndi_getDecodeLenBASE64

	arm_func_start DWCi_Ndi_getEncodeLenBASE64
DWCi_Ndi_getEncodeLenBASE64: ; 0x022EFA00
	ldr r1, _022EFA18 ; =0x55555556
	add r2, r0, #2
	smull r0, r3, r1, r2
	add r3, r3, r2, lsr #31
	mov r0, r3, lsl #2
	bx lr
	.align 2, 0
_022EFA18: .word 0x55555556
	arm_func_end DWCi_Ndi_getEncodeLenBASE64

	arm_func_start DWCi_Ndi_encodeBASE64
DWCi_Ndi_encodeBASE64: ; 0x022EFA1C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r7, r2
	mov r8, r1
	mov sb, r0
	cmp r7, #3
	movgt r2, #3
	add r0, sp, #0
	mov r1, r8
	mov r6, #0
	bl getNchar
	cmp r0, #0
	ble _022EFB00
	mov r5, #0
	ldr sl, _022EFB10 ; =szBASE64
	mov r4, r5
	mov fp, #0x2a
_022EFA5C:
	cmp r7, #3
	strltb r5, [sp, #2]
	cmp r7, #2
	strltb r4, [sp, #1]
	ldrb r1, [sp, #2]
	ldrb r2, [sp]
	ldrb r3, [sp, #1]
	mov lr, r1, asr #6
	mov ip, r2, asr #2
	orr lr, lr, r3, lsl #2
	mov r3, r3, asr #4
	and ip, ip, #0xff
	orr r2, r3, r2, lsl #4
	ldrsb ip, [sl, ip]
	and r2, r2, #0x3f
	ldrsb r2, [sl, r2]
	strb ip, [sb]
	and ip, lr, #0x3f
	cmp r0, #1
	strb r2, [sb, #1]
	ldrgtsb r2, [sl, ip]
	and r1, r1, #0x3f
	add r8, r8, r0
	movle r2, fp
	cmp r0, #2
	ldrgtsb r1, [sl, r1]
	strb r2, [sb, #2]
	add r6, r6, #4
	movle r1, #0x2a
	strb r1, [sb, #3]
	add sb, sb, #4
	subs r7, r7, r0
	beq _022EFB00
	cmp r7, #3
	movgt r2, #3
	movle r2, r7
	add r0, sp, #0
	mov r1, r8
	bl getNchar
	cmp r0, #0
	bgt _022EFA5C
_022EFB00:
	mov r1, #0
	mov r0, r6
	strb r1, [sb]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022EFB10: .word szBASE64
	arm_func_end DWCi_Ndi_encodeBASE64

	arm_func_start DWCi_Ndi_decodeBASE64
DWCi_Ndi_decodeBASE64: ; 0x022EFB14
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #8
	mov sb, r0
	mov r7, r2
	add r0, sp, #3
	mov r2, #4
	mov r6, #0
	mov r8, r1
	bl getNchar
	mov r5, r0
	mov r4, r6
	b _022EFC20
_022EFB44:
	ldrb r0, [sp, #3]
	mov r1, #0
	strb r1, [sp]
	strb r1, [sp, #1]
	strb r1, [sp, #2]
	bl decodeChar
	movs r4, r0
	bmi _022EFBCC
	ldrb r0, [sp, #4]
	mov r1, r4, lsl #2
	strb r1, [sp]
	bl decodeChar
	movs r4, r0
	bmi _022EFBCC
	ldrsb r2, [sp]
	ldrb r0, [sp, #5]
	mov r1, r4, lsl #4
	orr r2, r2, r4, asr #4
	strb r2, [sp]
	strb r1, [sp, #1]
	bl decodeChar
	movs r4, r0
	bmi _022EFBCC
	ldrsb r2, [sp, #1]
	ldrb r0, [sp, #6]
	mov r1, r4, lsl #6
	orr r2, r2, r4, asr #2
	strb r1, [sp, #2]
	strb r2, [sp, #1]
	bl decodeChar
	movs r4, r0
	ldrplsb r0, [sp, #2]
	orrpl r0, r0, r4
	strplb r0, [sp, #2]
_022EFBCC:
	sub r1, r5, #1
	cmp r1, #0
	mov r2, #0
	ble _022EFBF4
	add r3, sp, #0
_022EFBE0:
	ldrsb r0, [r3], #1
	add r2, r2, #1
	cmp r2, r1
	strb r0, [sb], #1
	blt _022EFBE0
_022EFBF4:
	sub r0, r5, #1
	sub r7, r7, #4
	cmp r7, #0
	add r8, r8, r5
	add r6, r6, r0
	ble _022EFC30
	add r0, sp, #3
	mov r1, r8
	mov r2, #4
	bl getNchar
	mov r5, r0
_022EFC20:
	cmp r5, #0
	ble _022EFC30
	cmp r4, #0
	bge _022EFB44
_022EFC30:
	mov r0, r6
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end DWCi_Ndi_decodeBASE64

	.rodata
szBASE64:
	.byte 0x41, 0x42, 0x43, 0x44, 0x45, 0x46, 0x47, 0x48, 0x49, 0x4a, 0x4b, 0x4c, 0x4d, 0x4e, 0x4f, 0x50
	.byte 0x51, 0x52, 0x53, 0x54, 0x55, 0x56, 0x57, 0x58, 0x59, 0x5a, 0x61, 0x62, 0x63, 0x64, 0x65, 0x66
	.byte 0x67, 0x68, 0x69, 0x6a, 0x6b, 0x6c, 0x6d, 0x6e, 0x6f, 0x70, 0x71, 0x72, 0x73, 0x74, 0x75, 0x76
	.byte 0x77, 0x78, 0x79, 0x7a, 0x30, 0x31, 0x32, 0x33, 0x34, 0x35, 0x36, 0x37, 0x38, 0x39, 0x2e, 0x2d
	.byte 0x00, 0x00, 0x00, 0x00
