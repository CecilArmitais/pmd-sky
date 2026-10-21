	.include "asm/macros.inc"
	.include "include/overlay_00_022D3C00.inc"

	.text

	arm_func_start count_digits
count_digits: ; 0x022D3C00
	b _022D3C08
_022D3C04:
	sub r1, r1, #1
	arm_func_end count_digits
_022D3C08:
	cmp r1, #0
	beq _022D3C20
	add r2, r0, r1, lsl #1
	ldrh r2, [r2, #-2]
	cmp r2, #0
	beq _022D3C04
_022D3C20:
	mov r0, r1
	bx lr

	arm_func_start CPSi_big_sign
CPSi_big_sign: ; 0x022D3C28
	stmdb sp!, {r3, lr}
	sub r2, r1, #1
	mov r2, r2, lsl #1
	ldrh r2, [r0, r2]
	tst r2, #0x8000
	mvnne r0, #0
	ldmneia sp!, {r3, pc}
	bl count_digits
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end CPSi_big_sign

	arm_func_start CPSi_big_add
CPSi_big_add: ; 0x022D3C58
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r7, r1
	mov r5, r3
	mov r8, r0
	mov r6, r2
	mov r0, r7
	mov r1, r5
	bl count_digits
	mov r4, r0
	mov r0, r6
	mov r1, r5
	bl count_digits
	cmp r4, r0
	movlt r4, r0
	cmp r4, r5
	addne r4, r4, #1
	mov ip, #0
	mov r3, ip
	cmp r4, #0
	ble _022D3CD0
_022D3CA8:
	mov r2, r3, lsl #1
	ldrh r1, [r7, r2]
	ldrh r0, [r6, r2]
	add r3, r3, #1
	cmp r3, r4
	add r0, r1, r0
	add r0, ip, r0
	strh r0, [r8, r2]
	mov ip, r0, lsr #0x10
	blt _022D3CA8
_022D3CD0:
	cmp r8, r7
	cmpne r8, r6
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	sub r1, r5, r3
	add r0, r8, r3, lsl #1
	mov r2, r1, lsl #1
	mov r1, #0
	bl MI_CpuFill8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end CPSi_big_add

	arm_func_start CPSi_big_add_small
CPSi_big_add_small: ; 0x022D3CF4
	stmdb sp!, {r4, lr}
	cmp r3, #0
	mov r4, #0
	ble _022D3D28
_022D3D04:
	mov lr, r4, lsl #1
	ldrh ip, [r1, lr]
	add r2, r2, ip
	strh r2, [r0, lr]
	movs r2, r2, lsr #0x10
	beq _022D3D28
	add r4, r4, #1
	cmp r4, r3
	blt _022D3D04
_022D3D28:
	cmp r0, r1
	ldmeqia sp!, {r4, pc}
	add r4, r4, #1
	cmp r4, r3
	ldmgeia sp!, {r4, pc}
_022D3D3C:
	mov ip, r4, lsl #1
	ldrh r2, [r1, ip]
	add r4, r4, #1
	cmp r4, r3
	strh r2, [r0, ip]
	blt _022D3D3C
	ldmia sp!, {r4, pc}
	arm_func_end CPSi_big_add_small

	arm_func_start CPSi_big_negate
CPSi_big_negate: ; 0x022D3D58
	stmdb sp!, {r3, lr}
	mov r3, r1
	cmp r3, #0
	mov ip, #0
	ble _022D3D88
_022D3D6C:
	mov r2, ip, lsl #1
	ldrh r1, [r0, r2]
	add ip, ip, #1
	cmp ip, r3
	mvn r1, r1
	strh r1, [r0, r2]
	blt _022D3D6C
_022D3D88:
	mov r1, r0
	mov r2, #1
	bl CPSi_big_add_small
	ldmia sp!, {r3, pc}
	arm_func_end CPSi_big_negate

	arm_func_start CPSi_big_sub
CPSi_big_sub: ; 0x022D3D98
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r7, r1
	mov r5, r3
	mov r8, r0
	mov r6, r2
	mov r0, r7
	mov r1, r5
	bl count_digits
	mov r4, r0
	mov r0, r6
	mov r1, r5
	bl count_digits
	cmp r4, r0
	movlt r4, r0
	mov ip, #0
	cmp r4, r5
	addne r4, r4, #1
	mov r3, ip
	b _022D3E04
_022D3DE4:
	mov r2, r3, lsl #1
	ldrh r1, [r7, r2]
	ldrh r0, [r6, r2]
	add r3, r3, #1
	sub r0, r1, r0
	add r0, ip, r0
	strh r0, [r8, r2]
	mov ip, r0, asr #0x10
_022D3E04:
	cmp r3, r4
	blt _022D3DE4
	cmp r3, r5
	bge _022D3E1C
	cmp ip, #0
	bne _022D3DE4
_022D3E1C:
	cmp r8, r7
	cmpne r8, r6
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	sub r1, r5, r3
	add r0, r8, r3, lsl #1
	mov r2, r1, lsl #1
	mov r1, #0
	bl MI_CpuFill8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end CPSi_big_sub

	arm_func_start CPSi_big_sub_small
CPSi_big_sub_small: ; 0x022D3E40
	stmdb sp!, {r4, lr}
	cmp r3, #0
	mov r4, #0
	ble _022D3E78
_022D3E50:
	mov lr, r4, lsl #1
	ldrh ip, [r1, lr]
	sub ip, ip, r2
	mov r2, ip, lsr #0x10
	strh ip, [r0, lr]
	ands r2, r2, #1
	beq _022D3E78
	add r4, r4, #1
	cmp r4, r3
	blt _022D3E50
_022D3E78:
	cmp r0, r1
	ldmeqia sp!, {r4, pc}
	add r4, r4, #1
	cmp r4, r3
	ldmgeia sp!, {r4, pc}
_022D3E8C:
	mov ip, r4, lsl #1
	ldrh r2, [r1, ip]
	add r4, r4, #1
	cmp r4, r3
	strh r2, [r0, ip]
	blt _022D3E8C
	ldmia sp!, {r4, pc}
	arm_func_end CPSi_big_sub_small

	arm_func_start CPSi_big_compare
CPSi_big_compare: ; 0x022D3EA8
	subs ip, r2, #1
	bmi _022D3ED8
_022D3EB0:
	mov r2, ip, lsl #1
	ldrh r3, [r1, r2]
	ldrh r2, [r0, r2]
	cmp r2, r3
	movhi r0, #1
	bxhi lr
	mvnlo r0, #0
	bxlo lr
	subs ip, ip, #1
	bpl _022D3EB0
_022D3ED8:
	mov r0, #0
	bx lr
	arm_func_end CPSi_big_compare

	arm_func_start CPSi_big_add_part
CPSi_big_add_part: ; 0x022D3EE0
	stmdb sp!, {r3, lr}
	b _022D3F00
_022D3EE8:
	mov lr, r2, lsl #1
	ldrh ip, [r0, lr]
	add r2, r2, #1
	add r1, r1, ip
	strh r1, [r0, lr]
	mov r1, r1, lsr #0x10
_022D3F00:
	cmp r1, #0
	ldmeqia sp!, {r3, pc}
	cmp r2, r3
	blt _022D3EE8
	ldmia sp!, {r3, pc}
	arm_func_end CPSi_big_add_part

	arm_func_start CPSi_big_mult
CPSi_big_mult: ; 0x022D3F14
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov r8, r3
	mov sl, r1
	mov sb, r2
	mov r2, r8, lsl #1
	mov r1, #0
	str r0, [sp]
	bl MI_CpuFill8
	mov r0, sl
	mov r1, r8
	bl count_digits
	mov fp, r0
	mov r0, sb
	mov r1, r8
	bl count_digits
	str r0, [sp, #4]
	cmp r0, #0
	mov r5, #0
	addle sp, sp, #8
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022D3F68:
	mov r6, #0
	sub r7, r8, r5
	mov r4, r5, lsl #1
	b _022D3F9C
_022D3F78:
	mov r0, r6, lsl #1
	ldrh r3, [sl, r0]
	ldrh r1, [sb, r4]
	ldr r0, [sp]
	add r2, r5, r6
	mul r1, r3, r1
	mov r3, r8
	bl CPSi_big_add_part
	add r6, r6, #1
_022D3F9C:
	cmp r6, fp
	cmplt r6, r7
	blt _022D3F78
	ldr r0, [sp, #4]
	add r5, r5, #1
	cmp r5, r0
	blt _022D3F68
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end CPSi_big_mult

	arm_func_start CPSi_big_mult_small
CPSi_big_mult_small: ; 0x022D3FC0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r1
	mov r4, r3
	mov r7, r0
	mov r0, r6
	mov r1, r4
	mov r5, r2
	bl count_digits
	mov r3, #0
	mov ip, r3
	cmp r0, #0
	ble _022D4010
_022D3FF0:
	mov r2, ip, lsl #1
	ldrh r1, [r6, r2]
	add ip, ip, #1
	cmp ip, r0
	mla r1, r5, r1, r3
	strh r1, [r7, r2]
	mov r3, r1, lsr #0x10
	blt _022D3FF0
_022D4010:
	cmp ip, r4
	movlt r0, ip, lsl #1
	addlt ip, ip, #1
	sub r1, r4, ip
	strlth r3, [r7, r0]
	mov r2, r1, lsl #1
	add r0, r7, ip, lsl #1
	mov r1, #0
	bl MI_CpuFill8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end CPSi_big_mult_small

	arm_func_start CPSi_big_sqr
CPSi_big_sqr: ; 0x022D4038
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sb, r1
	mov r8, r2
	mov sl, r0
	mov r0, sb
	mov r1, r8
	bl count_digits
	mov fp, r0
	cmp r8, fp, lsl #1
	mov r0, fp, lsl #1
	ble _022D4078
	sub r1, r8, r0
	add r0, sl, r0, lsl #1
	mov r2, r1, lsl #1
	mov r1, #0
	bl MI_CpuFill8
_022D4078:
	cmp fp, #0
	mov r4, #0
	ble _022D40CC
	mov r5, r4
	sub r2, r8, #1
_022D408C:
	cmp r5, r8
	bge _022D40CC
	mov r0, r4, lsl #1
	ldrh r3, [sb, r0]
	mov r0, r5, lsl #1
	cmp r5, r2
	mul r1, r3, r3
	strh r1, [sl, r0]
	beq _022D40CC
	add r4, r4, #1
	mov r1, r1, lsr #0x10
	add r0, sl, r0
	strh r1, [r0, #2]
	cmp r4, fp
	add r5, r5, #2
	blt _022D408C
_022D40CC:
	mov r6, #0
	cmp fp, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022D40D8:
	mov r0, r6, lsl #1
	add r4, r6, #1
	str r0, [sp]
	b _022D4148
_022D40E8:
	mov r0, r4, lsl #1
	ldrh r1, [sb, r0]
	ldr r0, [sp]
	ldrh r0, [sb, r0]
	mul r7, r1, r0
	ldr r0, _022D4168 ; =0x7FFF8000
	cmp r7, r0
	mov r0, sl
	bhi _022D4120
	mov r2, r5
	mov r3, r8
	mov r1, r7, lsl #1
	bl CPSi_big_add_part
	b _022D4144
_022D4120:
	mov r1, r7
	mov r2, r5
	mov r3, r8
	bl CPSi_big_add_part
	mov r1, r7
	mov r2, r5
	mov r0, sl
	mov r3, r8
	bl CPSi_big_add_part
_022D4144:
	add r4, r4, #1
_022D4148:
	cmp r4, fp
	addlt r5, r6, r4
	cmplt r5, r8
	blt _022D40E8
	add r6, r6, #1
	cmp r6, fp
	blt _022D40D8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D4168: .word 0x7FFF8000
	arm_func_end CPSi_big_sqr

	arm_func_start get48bits_1
get48bits_1: ; 0x022D416C
	ldrh r1, [r0]
	mov r0, #0
	bx lr
	arm_func_end get48bits_1

	arm_func_start get48bits_2
get48bits_2: ; 0x022D4178
	ldrh r1, [r0]
	ldrh r0, [r0, #-2]
	mov r0, r0, lsl #0x10
	bx lr
	arm_func_end get48bits_2

	arm_func_start get48bits_3
get48bits_3: ; 0x022D4188
	ldrh r1, [r0]
	ldrh r2, [r0, #-2]
	ldrh r3, [r0, #-4]
	orr r0, r3, r2, lsl #16
	bx lr
	arm_func_end get48bits_3

	arm_func_start get64bits
get64bits: ; 0x022D419C
	ldrh r2, [r0]
	ldrh r3, [r0, #-2]
	orr r1, r3, r2, lsl #16
	ldrh r2, [r0, #-4]
	ldrh r3, [r0, #-6]
	orr r0, r3, r2, lsl #16
	bx lr
	arm_func_end get64bits

	arm_func_start CPSi_big_div
CPSi_big_div: ; 0x022D41B8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x20
	ldr sb, [sp, #0x48]
	ldr r8, [sp, #0x4c]
	str r1, [sp, #4]
	add r6, r8, sb, lsl #1
	str r0, [sp]
	mov sl, r2
	mov r0, r6
	mov r2, sb, lsl #2
	mov r1, #0
	str r3, [sp, #8]
	add r7, r6, sb, lsl #1
	bl MI_CpuFill8
	ldr r0, [sp, #4]
	mov r1, sb
	bl count_digits
	mov fp, r0
	mov r0, sl
	mov r1, sb
	bl count_digits
	mov r5, r0
	cmp fp, #0
	cmpgt r5, #0
	ble _022D4350
	sub r0, sb, fp
	add r0, r5, r0
	sub r4, r0, #1
	cmp r4, sb
	blt _022D4244
	ldr r0, [sp, #4]
	mov r1, r7
	mov r2, sb, lsl #1
	bl MI_CpuCopy8
	b _022D4350
_022D4244:
	ldr r0, [sp, #4]
	add r1, r6, r4, lsl #1
	mov r2, fp, lsl #1
	bl MI_CpuCopy8
	cmp r5, #2
	ble _022D4278
	add r0, sl, r5, lsl #1
	sub r0, r0, #2
	mov fp, r5, lsl #1
	bl get48bits_3
	str r0, [sp, #0x18]
	str r1, [sp, #0x10]
	b _022D42AC
_022D4278:
	add r0, sl, r5, lsl #1
	cmp r5, #1
	sub r0, r0, #2
	ble _022D429C
	mov fp, r5, lsl #1
	bl get48bits_2
	str r0, [sp, #0x18]
	str r1, [sp, #0x10]
	b _022D42AC
_022D429C:
	mov fp, r5, lsl #1
	bl get48bits_1
	str r0, [sp, #0x18]
	str r1, [sp, #0x10]
_022D42AC:
	cmp r4, sb
	bge _022D4350
	mov r0, sb, lsl #1
	sub r0, r0, #1
	mov r0, r0, lsl #1
	str r0, [sp, #0x14]
_022D42C4:
	ldr r2, [sp, #0x14]
	mov r1, r6
	add r0, r6, #2
	bl memmove
	add r0, r7, fp
	bl get64bits
	ldr r2, [sp, #0x18]
	ldr r3, [sp, #0x10]
	bl _ll_udiv
	mov r5, r0
	ldr r0, _022D4394 ; =0x0000FFFF
	cmp r5, r0
	movhi r5, r0
_022D42F8:
	mov r2, r5, lsl #0x10
	mov r0, r8
	mov r1, sl
	mov r2, r2, lsr #0x10
	mov r3, sb
	bl CPSi_big_mult_small
	mov r0, r7
	mov r1, r8
	mov r2, sb
	bl CPSi_big_compare
	cmp r0, #0
	sublt r5, r5, #1
	blt _022D42F8
	mov r0, r7
	mov r1, r7
	mov r2, r8
	mov r3, sb
	bl CPSi_big_sub
	strh r5, [r6]
	add r4, r4, #1
	cmp r4, sb
	blt _022D42C4
_022D4350:
	ldr r0, [sp]
	cmp r0, #0
	beq _022D436C
	ldr r1, [sp]
	mov r0, r6
	mov r2, sb, lsl #1
	bl MI_CpuCopy8
_022D436C:
	ldr r0, [sp, #8]
	cmp r0, #0
	addeq sp, sp, #0x20
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sp, #8]
	mov r0, r7
	mov r2, sb, lsl #1
	bl MI_CpuCopy8
	add sp, sp, #0x20
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D4394: .word 0x0000FFFF
	arm_func_end CPSi_big_div

	arm_func_start CPSi_big_power
CPSi_big_power: ; 0x022D4398
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc
	ldr r4, _022D4524 ; =ov00_0232508C
	mov r8, r3
	ldr r3, [r4]
	mov sl, r0
	mov r0, r8, lsl #3
	ldr r7, [sp, #0x30]
	str r1, [sp, #8]
	mov sb, r2
	blx r3
	movs r4, r0
	addeq sp, sp, #0xc
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	sub r1, r8, #1
	add r0, sl, #2
	mov r2, r1, lsl #1
	mov r1, #0
	add r5, r4, r8, lsl #1
	bl MI_CpuFill8
	mov r2, #1
	mov r0, sb
	mov r1, r8
	strh r2, [sl]
	bl count_digits
	sub r0, r8, r0
	mov r6, r0, lsl #4
	cmp r6, r8, lsl #4
	bhs _022D444C
	mov r2, #0x8000
_022D4410:
	sub r0, r8, r6, asr #4
	add r0, sb, r0, lsl #1
	ldrh r0, [r0, #-2]
	and r1, r6, #0xf
	tst r0, r2, lsr r1
	beq _022D4440
	ldr r0, [sp, #8]
	mov r1, sl
	mov r2, r8, lsl #1
	bl MI_CpuCopy8
	add r6, r6, #1
	b _022D444C
_022D4440:
	add r6, r6, #1
	cmp r6, r8, lsl #4
	blo _022D4410
_022D444C:
	cmp r6, r8, lsl #4
	bhs _022D450C
	mov fp, r8, lsl #1
_022D4458:
	mov r0, r4
	mov r1, sl
	mov r2, r8
	bl CPSi_big_sqr
	mov r0, r4
	mov r1, sl
	mov r2, fp
	bl MI_CpuCopy8
	cmp r7, #0
	beq _022D449C
	str r8, [sp]
	mov r0, #0
	mov r1, sl
	mov r2, r7
	mov r3, sl
	str r5, [sp, #4]
	bl CPSi_big_div
_022D449C:
	sub r0, r8, r6, asr #4
	add r0, sb, r0, lsl #1
	ldrh r1, [r0, #-2]
	and r2, r6, #0xf
	mov r0, #0x8000
	tst r1, r0, lsr r2
	beq _022D4500
	ldr r2, [sp, #8]
	mov r0, r4
	mov r1, sl
	mov r3, r8
	bl CPSi_big_mult
	mov r0, r4
	mov r1, sl
	mov r2, fp
	bl MI_CpuCopy8
	cmp r7, #0
	beq _022D4500
	str r8, [sp]
	mov r0, #0
	mov r1, sl
	mov r2, r7
	mov r3, sl
	str r5, [sp, #4]
	bl CPSi_big_div
_022D4500:
	add r6, r6, #1
	cmp r6, r8, lsl #4
	blo _022D4458
_022D450C:
	ldr r1, _022D4528 ; =ov00_023250B8
	mov r0, r4
	ldr r1, [r1]
	blx r1
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D4524: .word ov00_0232508C
_022D4528: .word ov00_023250B8
	arm_func_end CPSi_big_power

	arm_func_start CPSi_big_modinv
CPSi_big_modinv: ; 0x022D452C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	ldr sb, [sp, #0x38]
	mov sl, r3
	add fp, sb, sl, lsl #1
	add r4, fp, sl, lsl #1
	add r5, r4, sl, lsl #1
	add r6, r5, sl, lsl #1
	add r7, r6, sl, lsl #1
	str r0, [sp, #8]
	mov r0, r1
	add r1, r7, sl, lsl #1
	str r1, [sp, #0x10]
	mov r8, sl, lsl #1
	str r2, [sp, #0xc]
	mov r1, sb
	mov r2, r8
	bl MI_CpuCopy8
	ldr r0, [sp, #0xc]
	mov r1, r4
	mov r2, r8
	bl MI_CpuCopy8
	mov r0, #1
	strh r0, [r4, r8]
	mov r0, sb
	mov r1, sl
	bl CPSi_big_sign
	cmp r0, #0
	ble _022D463C
_022D45A0:
	ldr r3, [sp, #0x10]
	str sl, [sp]
	str r3, [sp, #4]
	mov r0, fp
	mov r1, r4
	mov r2, sb
	mov r3, r7
	bl CPSi_big_div
	mov r0, sb
	mov r1, r4
	mov r2, r8
	bl MI_CpuCopy8
	mov r0, r7
	mov r1, sb
	mov r2, r8
	bl MI_CpuCopy8
	mov r0, r7
	mov r1, fp
	mov r2, r5
	mov r3, sl
	bl CPSi_big_mult
	mov r0, r7
	mov r1, r6
	mov r2, r7
	mov r3, sl
	bl CPSi_big_sub
	mov r0, r5
	mov r1, r6
	mov r2, r8
	bl MI_CpuCopy8
	mov r0, r7
	mov r1, r5
	mov r2, r8
	bl MI_CpuCopy8
	mov r0, sb
	mov r1, sl
	bl CPSi_big_sign
	cmp r0, #0
	bgt _022D45A0
_022D463C:
	ldr r2, [sp, #0xc]
	mov r0, r6
	mov r1, r6
	mov r3, sl
	bl CPSi_big_add
	ldr r2, [sp, #0xc]
	ldr r3, [sp, #8]
	ldr r4, [sp, #0x10]
	str sl, [sp]
	mov r1, r6
	mov r0, #0
	str r4, [sp, #4]
	bl CPSi_big_div
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end CPSi_big_modinv

	arm_func_start CPSi_big_montmult
CPSi_big_montmult: ; 0x022D4678
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r6, r3
	mov r4, r6, lsl #1
	mov r8, r2
	mov r2, r4
	mov r7, r0
	mov sb, r1
	ldr r5, [sp, #0x20]
	bl MI_CpuCopy8
	cmp r8, #1
	bne _022D46B8
	mov r0, r7
	mov r1, sb
	mov r2, r6
	bl CPSi_big_sqr
	b _022D46D4
_022D46B8:
	cmp r8, #0
	beq _022D46D4
	mov r0, r7
	mov r1, sb
	mov r2, r8
	mov r3, r6
	bl CPSi_big_mult
_022D46D4:
	ldr r0, [sp, #0x2c]
	ldr r2, [sp, #0x28]
	mov r1, r7
	mov r3, r5
	bl CPSi_big_mult
	sub r1, r6, r5
	ldr r0, [sp, #0x2c]
	mov r8, r1, lsl #1
	mov r2, r8
	add r0, r0, r5, lsl #1
	mov r1, #0
	bl MI_CpuFill8
	ldr r0, [sp, #0x30]
	ldr r1, [sp, #0x2c]
	ldr r2, [sp, #0x24]
	mov r3, r6
	bl CPSi_big_mult
	mov r0, r7
	mov r1, r7
	ldr r2, [sp, #0x30]
	mov r3, r6
	bl CPSi_big_add
	mov r2, r8
	mov r0, r7
	add r1, r7, r5, lsl #1
	bl memmove
	add r0, r7, r6, lsl #1
	sub r0, r0, r5, lsl #1
	mov r2, r5, lsl #1
	mov r1, #0
	bl MI_CpuFill8
	mov r0, r7
	ldr r1, [sp, #0x24]
	mov r2, r6
	bl CPSi_big_compare
	cmp r0, #0
	beq _022D4774
	cmp r0, #1
	beq _022D4788
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022D4774:
	mov r0, r7
	mov r2, r4
	mov r1, #0
	bl MI_CpuFill8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022D4788:
	ldr r2, [sp, #0x24]
	mov r0, r7
	mov r1, r7
	mov r3, r6
	bl CPSi_big_sub
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end CPSi_big_montmult

	arm_func_start CPSi_big_montpower
CPSi_big_montpower: ; 0x022D47A0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x2c
	mov sl, r3
	mov r3, #0x16
	mul r4, sl, r3
	ldr r3, _022D49A4 ; =ov00_0232508C
	mov fp, r0
	ldr r3, [r3]
	mov r0, r4
	ldr sb, [sp, #0x50]
	str r1, [sp, #0x14]
	str r2, [sp, #0x18]
	blx r3
	str r0, [sp, #0x28]
	cmp r0, #0
	addeq sp, sp, #0x2c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r2, r4
	mov r1, #0
	bl MI_CpuFill8
	ldr r0, [sp, #0x28]
	mov r1, sl
	add r6, r0, sl, lsl #1
	add r0, r6, sl, lsl #1
	add r7, r0, sl, lsl #1
	add r8, r7, sl, lsl #1
	str r0, [sp, #0x24]
	add r0, r8, sl, lsl #1
	str r0, [sp, #0x20]
	add r5, r0, sl, lsl #1
	mov r0, sb
	bl count_digits
	mov r4, r0
	ldr r0, [sp, #0x28]
	mov r2, #1
	mov r1, r4, lsl #1
	strh r2, [r0, r1]
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	str r0, [sp]
	mov r0, r6
	mov r2, sb
	mov r3, sl
	bl CPSi_big_modinv
	ldr r1, [sp, #0x28]
	mov r0, r7
	mov r2, r6
	mov r3, sl
	bl CPSi_big_mult
	mov r0, r6
	mov r1, r7
	mov r2, #1
	mov r3, sl
	bl CPSi_big_sub_small
	str sl, [sp]
	mov r0, r6
	mov r1, r6
	mov r2, sb
	mov r3, #0
	str r5, [sp, #4]
	bl CPSi_big_div
	ldr r1, [sp, #0x14]
	ldr r0, [sp, #0x24]
	ldr r2, [sp, #0x28]
	mov r3, sl
	bl CPSi_big_mult
	ldr r1, [sp, #0x24]
	str sl, [sp]
	mov r0, #0
	mov r2, sb
	mov r3, r1
	str r5, [sp, #4]
	bl CPSi_big_div
	str sl, [sp]
	ldr r1, [sp, #0x28]
	mov r0, #0
	mov r2, sb
	mov r3, fp
	str r5, [sp, #4]
	bl CPSi_big_div
	movs r0, r4, lsl #4
	mov r5, #0
	str r0, [sp, #0x1c]
	beq _022D4968
_022D48F0:
	stmia sp, {r4, sb}
	str r6, [sp, #8]
	str r7, [sp, #0xc]
	ldr r1, [sp, #0x20]
	mov r0, fp
	mov r2, #1
	mov r3, sl
	str r8, [sp, #0x10]
	bl CPSi_big_montmult
	ldr r1, [sp, #0x18]
	sub r2, r4, r5, asr #4
	add r1, r1, r2, lsl #1
	ldrh r2, [r1, #-2]
	and r0, r5, #0xf
	mov r1, #0x8000
	tst r2, r1, lsr r0
	beq _022D4958
	stmia sp, {r4, sb}
	str r6, [sp, #8]
	str r7, [sp, #0xc]
	ldr r1, [sp, #0x20]
	ldr r2, [sp, #0x24]
	mov r0, fp
	mov r3, sl
	str r8, [sp, #0x10]
	bl CPSi_big_montmult
_022D4958:
	ldr r0, [sp, #0x1c]
	add r5, r5, #1
	cmp r5, r0
	blo _022D48F0
_022D4968:
	stmia sp, {r4, sb}
	str r6, [sp, #8]
	str r7, [sp, #0xc]
	ldr r1, [sp, #0x20]
	mov r0, fp
	mov r3, sl
	mov r2, #0
	str r8, [sp, #0x10]
	bl CPSi_big_montmult
	ldr r1, _022D49A8 ; =ov00_023250B8
	ldr r0, [sp, #0x28]
	ldr r1, [r1]
	blx r1
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D49A4: .word ov00_0232508C
_022D49A8: .word ov00_023250B8
	arm_func_end CPSi_big_montpower

	arm_func_start CPSi_big_from_char
CPSi_big_from_char: ; 0x022D49AC
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	mov r5, r2
	mov r2, r3, lsl #1
	mov r1, #0
	mov r4, r0
	bl MI_CpuFill8
	sub r0, r5, #1
	cmp r5, #1
	add r6, r6, r0
	ble _022D49F8
_022D49D8:
	ldrb r1, [r6]
	ldrb r0, [r6, #-1]
	sub r5, r5, #2
	cmp r5, #1
	add r0, r1, r0, lsl #8
	strh r0, [r4], #2
	sub r6, r6, #2
	bgt _022D49D8
_022D49F8:
	cmp r5, #0
	ldrgtb r0, [r6]
	strgth r0, [r4]
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end CPSi_big_from_char

	arm_func_start CPSi_char_from_big
CPSi_char_from_big: ; 0x022D4A08
	sub r3, r2, #1
	cmp r2, #1
	add r0, r0, r3
	ble _022D4A3C
_022D4A18:
	ldrh r3, [r1]
	sub ip, r0, #1
	sub r2, r2, #2
	strb r3, [r0], #-2
	ldrh r3, [r1], #2
	cmp r2, #1
	mov r3, r3, asr #8
	strb r3, [ip]
	bgt _022D4A18
_022D4A3C:
	cmp r2, #0
	ldrgth r1, [r1]
	strgtb r1, [r0]
	bx lr
	arm_func_end CPSi_char_from_big

	arm_func_start MD5Init_Ghi
MD5Init_Ghi: ; 0x022D4A4C
	ldr ip, _022D4A54 ; =DGT_Hash1Reset
	bx ip
	.align 2, 0
_022D4A54: .word DGT_Hash1Reset
	arm_func_end MD5Init_Ghi

	arm_func_start MD5Update_Ghi
MD5Update_Ghi: ; 0x022D4A58
	ldr ip, _022D4A60 ; =DGT_Hash1SetSource
	bx ip
	.align 2, 0
_022D4A60: .word DGT_Hash1SetSource
	arm_func_end MD5Update_Ghi

	arm_func_start MD5Final_Ghi
MD5Final_Ghi: ; 0x022D4A64
	ldr ip, _022D4A6C ; =DGT_Hash1GetDigest_R
	bx ip
	.align 2, 0
_022D4A6C: .word DGT_Hash1GetDigest_R
	arm_func_end MD5Final_Ghi

