	.include "asm/macros.inc"
	.include "include/gsSHA1.inc"

	.text

	arm_func_start SHA1Reset_Gsi
SHA1Reset_Gsi: ; 0x022F770C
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
	arm_func_end SHA1Reset_Gsi

	arm_func_start SHA1Result_Gsi
SHA1Result_Gsi: ; 0x022F7774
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
	bl SHA1PadMessage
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
	arm_func_end SHA1Result_Gsi

	arm_func_start SHA1Input_Ghi
SHA1Input_Ghi: ; 0x022F780C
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
	bl SHA1ProcessMessageBlock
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
	arm_func_end SHA1Input_Ghi

	arm_func_start SHA1ProcessMessageBlock
SHA1ProcessMessageBlock: ; 0x022F78D0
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
	arm_func_end SHA1ProcessMessageBlock

	arm_func_start SHA1PadMessage
SHA1PadMessage: ; 0x022F7B24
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
	bl SHA1ProcessMessageBlock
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
	bl SHA1ProcessMessageBlock
	ldmia sp!, {r4, pc}
	arm_func_end SHA1PadMessage
