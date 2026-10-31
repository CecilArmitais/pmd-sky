	.include "asm/macros.inc"
	.include "asm/include/wram_frag_TPi_DetectTouch.inc"

	.text

	arm_func_start TPi_DetectTouch
TPi_DetectTouch: ; 0x038043A4
	stmdb sp!, {r3, lr}
	mov r0, #0x8000
	bl sub_037FE5A8
	ldr r2, _03804480 ; =0x040001C0
_038043B4:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _038043B4
	ldr r1, _03804484 ; =0x00008A01
	ldr r0, _03804488 ; =0x040001C2
	strh r1, [r2]
	mov r1, #0x84
	strh r1, [r0]
	sub r1, r0, #2
_038043D8:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _038043D8
	bl sub_03804498
	ldr r1, _0380448C ; =0x00008201
	ldr r0, _03804480 ; =0x040001C0
	strh r1, [r0]
	bl sub_03804498
	ldr r0, _03804490 ; =_03809E48
	ldrh r0, [r0]
	cmp r0, #0
	bne _03804420
	ldr r0, _03804494 ; =0x04000136
	ldrh r0, [r0]
	tst r0, #0x40
	moveq r0, #1
	movne r0, #0
	b _03804478
_03804420:
	ldr r2, _03804494 ; =0x04000136
	ldrh r0, [r2]
	tst r0, #0x40
	moveq r0, #1
	beq _03804478
	ldr r1, _03804484 ; =0x00008A01
	mov r0, #0x84
	strh r1, [r2, #0x8a]
	strh r0, [r2, #0x8c]
_03804444:
	ldrh r0, [r2, #0x8a]
	tst r0, #0x80
	bne _03804444
	bl sub_03804498
	ldr r1, _0380448C ; =0x00008201
	ldr r0, _03804480 ; =0x040001C0
	strh r1, [r0]
	bl sub_03804498
	ldr r0, _03804494 ; =0x04000136
	ldrh r0, [r0]
	tst r0, #0x40
	movne r0, #0
	moveq r0, #2
_03804478:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_03804480: .word 0x040001C0
_03804484: .word 0x00008A01
_03804488: .word 0x040001C2
_0380448C: .word 0x00008201
_03804490: .word _03809E48
_03804494: .word 0x04000136
	arm_func_end TPi_DetectTouch

	arm_func_start sub_03804498
sub_03804498: ; 0x03804498
	ldr r0, _038044B8 ; =0x040001C2
	mov r1, #0
	strh r1, [r0]
	sub r1, r0, #2
_038044A8:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _038044A8
	bx lr
	.align 2, 0
_038044B8: .word 0x040001C2
	arm_func_end sub_03804498

	arm_func_start TPi_DetectPos
TPi_DetectPos: ; 0x038044BC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x14
	cmp r2, #0
	ldr r2, _03804698 ; =0x040001C0
	mov r5, r3
	moveq r3, #0xd1
	moveq r4, #1
	mov r7, r0
	mov r6, r1
	movne r3, #0x91
	movne r4, #2
_038044E8:
	ldrh r0, [r2]
	tst r0, #0x80
	bne _038044E8
	ldr r1, _0380469C ; =0x00008A01
	ldr r0, _038046A0 ; =0x040001C2
	strh r1, [r2]
	and r2, r3, #0xff
	strh r2, [r0]
	sub r1, r0, #2
_0380450C:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _0380450C
	mov r0, r2, lsl #0x10
	ldr r2, _03804698 ; =0x040001C0
	mov ip, #0
	ldr r8, _038046A4 ; =0x00007FF8
	add r1, sp, #0
	mov r0, r0, lsr #0x10
	mov r3, ip
_03804534:
	strh r3, [r2, #2]
_03804538:
	ldrh sb, [r2]
	tst sb, #0x80
	bne _03804538
	ldrh sb, [r2, #2]
	and sb, sb, #0xff
	mov lr, sb, lsl #0x10
	mov sb, lr, lsr #8
	str sb, [r1, ip, lsl #2]
	strh r0, [r2, #2]
_0380455C:
	ldrh sb, [r2]
	tst sb, #0x80
	bne _0380455C
	ldrh lr, [r2, #2]
	ldr sb, [r1, ip, lsl #2]
	and lr, lr, #0xff
	mov lr, lr, lsl #0x10
	orr sb, sb, lr, lsr #16
	and lr, sb, r8
	mov lr, lr, asr #3
	str lr, [r1, ip, lsl #2]
	add ip, ip, #1
	cmp ip, #5
	blt _03804534
	ldr r0, _038046A8 ; =0x00008201
	strh r0, [r2]
	bl sub_03804498
	mov r8, #0
	mov sb, r8
	add r2, sp, #0
_038045AC:
	ldr r1, [r2, sb, lsl #2]
	add r3, sb, #1
	b _038045D0
_038045B8:
	ldr r0, [r2, r3, lsl #2]
	add r3, r3, #1
	subs r0, r1, r0
	rsbmi r0, r0, #0
	cmp r0, r8
	movgt r8, r0
_038045D0:
	cmp r3, #5
	blt _038045B8
	add sb, sb, #1
	cmp sb, #4
	blt _038045AC
	strh r8, [r5]
	mov r8, #0
	add r0, sp, #0
	b _03804668
_038045F4:
	ldr r3, [r0, r8, lsl #2]
	add sb, r8, #1
	b _0380465C
_03804600:
	ldr r2, [r0, sb, lsl #2]
	subs r1, r3, r2
	rsbmi r1, r1, #0
	cmp r1, r6
	bgt _03804658
	add r1, sb, #1
	b _03804650
_0380461C:
	ldr r5, [r0, r1, lsl #2]
	subs ip, r3, r5
	rsbmi ip, ip, #0
	cmp ip, r6
	bgt _0380464C
	add r0, r2, r3, lsl #1
	add r0, r5, r0
	mov r0, r0, asr #2
	bic r0, r0, #7
	strh r0, [r7]
	mov r0, #0
	b _0380468C
_0380464C:
	add r1, r1, #1
_03804650:
	cmp r1, #5
	blt _0380461C
_03804658:
	add sb, sb, #1
_0380465C:
	cmp sb, #4
	blt _03804600
	add r8, r8, #1
_03804668:
	cmp r8, #3
	blt _038045F4
	ldr r2, [sp]
	ldr r1, [sp, #0x10]
	mov r0, r4
	add r1, r2, r1
	mov r1, r1, asr #1
	bic r1, r1, #7
	strh r1, [r7]
_0380468C:
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_03804698: .word 0x040001C0
_0380469C: .word 0x00008A01
_038046A0: .word 0x040001C2
_038046A4: .word 0x00007FF8
_038046A8: .word 0x00008201
	arm_func_end TPi_DetectPos

	arm_func_start TP_ExecSampling
TP_ExecSampling: ; 0x038046AC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	movs r6, r1
	mov r5, r2
	mov r1, #0
	mov r7, r0
	strh r1, [r5]
	rsbmi r6, r6, #0
	bl TPi_DetectTouch
	movs r4, r0
	bne _03804714
	ldr r1, [r7]
	mov r0, #0x1000
	rsb r0, r0, #0
	and r1, r1, r0
	ldr r0, _03804890 ; =0xFF000FFF
	and r0, r1, r0
	bic r1, r0, #0x1000000
	bic r0, r1, #0x6000000
	str r1, [r7]
	orr r1, r0, #0x6000000
	str r1, [r7]
	ldr r0, _03804894 ; =_03809E48
	mov r1, #0
	strh r1, [r0]
	b _03804884
_03804714:
	add r0, sp, #4
	add r3, sp, #2
	mov r1, r6
	mov r2, #0
	bl TPi_DetectPos
	ldr r1, [r7]
	mov r0, r0, lsl #0x1e
	bic r1, r1, #0x6000000
	orr ip, r1, r0, lsr #5
	str ip, [r7]
	mov r1, #0x1000
	rsb r1, r1, #0
	ldrh r2, [sp, #4]
	and ip, ip, r1
	and r1, r2, r1, lsr #20
	orr ip, ip, r1
	add r0, sp, #4
	add r3, sp, #0
	mov r1, r6
	mov r2, #1
	str ip, [r7]
	bl TPi_DetectPos
	cmp r0, #2
	bne _03804794
	ldr r1, [r7]
	mov r0, r1, lsl #5
	mov r0, r0, lsr #0x1e
	orr r0, r0, #2
	bic r1, r1, #0x6000000
	mov r0, r0, lsl #0x1e
	orr r0, r1, r0, lsr #5
	str r0, [r7]
_03804794:
	ldrh r1, [sp, #4]
	ldr r2, [r7]
	ldr r0, _03804890 ; =0xFF000FFF
	mov r1, r1, lsl #0x14
	and r0, r2, r0
	orr r2, r0, r1, lsr #8
	ldr r1, _03804898 ; =0x00008A01
	ldr r0, _0380489C ; =0x040001C0
	str r2, [r7]
	strh r1, [r0]
	mov r6, #0
_038047C0:
	bl sub_03804498
	add r6, r6, #1
	cmp r6, #0xc
	blt _038047C0
	ldr r1, _038048A0 ; =0x00008201
	ldr r0, _0380489C ; =0x040001C0
	strh r1, [r0]
	bl sub_03804498
	cmp r4, #2
	ldreq r0, [r7]
	biceq r0, r0, #0x6000000
	orreq r0, r0, #0x6000000
	streq r0, [r7]
	bl TPi_DetectTouch
	cmp r0, #0
	beq _03804864
	cmp r0, #1
	beq _03804834
	cmp r0, #2
	bne _03804880
	ldr r1, [r7]
	ldr r0, _03804894 ; =_03809E48
	orr r2, r1, #0x1000000
	bic r1, r2, #0x6000000
	orr r1, r1, #0x6000000
	str r1, [r7]
	mov r1, #0
	strh r1, [r0]
	b _03804884
_03804834:
	ldr r1, [r7]
	ldr r0, _03804894 ; =_03809E48
	orr r1, r1, #0x1000000
	str r1, [r7]
	mov r2, #1
	ldrh r1, [sp]
	ldrh r3, [sp, #2]
	strh r2, [r0]
	cmp r3, r1
	movlo r3, r1
	strh r3, [r5]
	b _03804884
_03804864:
	ldr r1, [r7]
	ldr r0, _03804894 ; =_03809E48
	bic r1, r1, #0x1000000
	str r1, [r7]
	mov r1, #0
	strh r1, [r0]
	b _03804884
_03804880:
	bl sub_037FDE70
_03804884:
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_03804890: .word 0xFF000FFF
_03804894: .word _03809E48
_03804898: .word 0x00008A01
_0380489C: .word 0x040001C0
_038048A0: .word 0x00008201
	arm_func_end TP_ExecSampling
