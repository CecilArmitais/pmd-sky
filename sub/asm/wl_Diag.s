	.include "asm/macros.inc"
	.include "asm/include/wl_Diag.inc"

	.text

	arm_func_start DiagMacRegister
DiagMacRegister: ; 0x027EB220
	stmdb sp!, {r4, r5, r6, lr}
	mov ip, #0
	ldr r0, _027EB3B4 ; =_027F7554
	ldr r6, _027EB3B8 ; =_027F74E4
	mov r3, ip
	mov r1, ip
	b _027EB294
_027EB23C:
	mov r4, r3, lsl #1
	ldrh r5, [r6, r4]
	mov r2, r1
	b _027EB288
_027EB24C:
	mov lr, r2, lsl #2
	add r4, r0, r2, lsl #2
	ldrh lr, [r0, lr]
	ldrh r4, [r4, #2]
	add lr, lr, #0x4800000
	and r4, r5, r4
	add lr, lr, #0x8000
	strh r4, [lr]
	ldrh lr, [lr]
	cmp lr, r4
	beq _027EB284
	cmp ip, #0x20
	add ip, ip, #1
	bhi _027EB38C
_027EB284:
	add r2, r2, #1
_027EB288:
	cmp r2, #0x1b
	blo _027EB24C
	add r3, r3, #1
_027EB294:
	cmp r3, #3
	blo _027EB23C
	ldr r4, _027EB3BC ; =0x00001234
	ldr r3, _027EB3B4 ; =_027F7554
	mov r5, #0
_027EB2A8:
	mov r0, r5, lsl #2
	add r1, r3, r5, lsl #2
	ldrh r0, [r3, r0]
	ldrh r2, [r1, #2]
	add r1, r4, #0x234
	add r0, r0, #0x4800000
	add r1, r1, #0x1000
	add r5, r5, #1
	and r2, r4, r2
	add r0, r0, #0x8000
	mov r1, r1, lsl #0x10
	strh r2, [r0]
	cmp r5, #0x1b
	mov r4, r1, lsr #0x10
	blo _027EB2A8
	ldr r5, _027EB3BC ; =0x00001234
	ldr r3, _027EB3B4 ; =_027F7554
	mov r4, #0
	b _027EB33C
_027EB2F4:
	mov r0, r4, lsl #2
	ldrh r0, [r3, r0]
	add r1, r3, r4, lsl #2
	add r0, r0, #0x4800000
	add r0, r0, #0x8000
	ldrh r1, [r1, #2]
	ldrh r2, [r0]
	and r0, r5, r1
	cmp r2, r0
	beq _027EB328
	cmp ip, #0x20
	add ip, ip, #1
	bhi _027EB38C
_027EB328:
	add r0, r5, #0x234
	add r0, r0, #0x1000
	mov r0, r0, lsl #0x10
	mov r5, r0, lsr #0x10
	add r4, r4, #1
_027EB33C:
	cmp r4, #0x1b
	blo _027EB2F4
	mov r3, #0
	ldr r2, _027EB3B4 ; =_027F7554
	mov r1, r3
	b _027EB384
_027EB354:
	mov r0, r3, lsl #2
	ldrh r0, [r2, r0]
	add r0, r0, #0x4800000
	add r0, r0, #0x8000
	strh r1, [r0]
	ldrh r0, [r0]
	cmp r0, #0
	beq _027EB380
	cmp ip, #0x20
	add ip, ip, #1
	bhi _027EB38C
_027EB380:
	add r3, r3, #1
_027EB384:
	cmp r3, #0x1b
	blo _027EB354
_027EB38C:
	cmp ip, #0
	beq _027EB3AC
	ldr r0, _027EB3C0 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r1, [r0, #0x3e]
	orr r1, r1, #1
	strh r1, [r0, #0x3e]
_027EB3AC:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_027EB3B4: .word _027F7554
_027EB3B8: .word _027F74E4
_027EB3BC: .word 0x00001234
_027EB3C0: .word 0x0380FFF4
	arm_func_end DiagMacRegister

	arm_func_start DiagMacMemory
DiagMacMemory: ; 0x027EB3C4
	stmdb sp!, {r3, lr}
	ldr lr, _027EB53C ; =0x04804000
	mov r0, #0
	ldr r3, _027EB540 ; =0x0000FFFF
	mov r2, r0
_027EB3D8:
	sub r1, r3, #1
	mov ip, r3
	mov r1, r1, lsl #0x10
	add r2, r2, #2
	cmp r2, #0x2000
	mov r3, r1, lsr #0x10
	strh ip, [lr], #2
	blo _027EB3D8
	ldr r2, _027EB53C ; =0x04804000
	ldr r3, _027EB540 ; =0x0000FFFF
	mov ip, #0
	b _027EB434
_027EB408:
	ldrh r1, [r2]
	cmp r1, r3
	beq _027EB420
	cmp r0, #0x20
	add r0, r0, #1
	bhi _027EB514
_027EB420:
	sub r1, r3, #1
	mov r1, r1, lsl #0x10
	add ip, ip, #2
	add r2, r2, #2
	mov r3, r1, lsr #0x10
_027EB434:
	cmp ip, #0x2000
	blo _027EB408
	ldr r2, _027EB53C ; =0x04804000
	ldr r3, _027EB544 ; =0x00005A5A
	mov ip, #0
_027EB448:
	mvn r1, r3
	add ip, ip, #2
	mov r1, r1, lsl #0x10
	strh r3, [r2], #2
	cmp ip, #0x2000
	mov r3, r1, lsr #0x10
	blo _027EB448
	ldr r2, _027EB53C ; =0x04804000
	ldr r3, _027EB544 ; =0x00005A5A
	mov ip, #0
	b _027EB4A0
_027EB474:
	ldrh r1, [r2]
	cmp r1, r3
	beq _027EB48C
	cmp r0, #0x20
	add r0, r0, #1
	bhi _027EB514
_027EB48C:
	mvn r1, r3
	mov r1, r1, lsl #0x10
	add ip, ip, #2
	add r2, r2, #2
	mov r3, r1, lsr #0x10
_027EB4A0:
	cmp ip, #0x2000
	blo _027EB474
	ldr r2, _027EB53C ; =0x04804000
	ldr r3, _027EB548 ; =0x0000A5A5
	mov ip, #0
_027EB4B4:
	mvn r1, r3
	add ip, ip, #2
	mov r1, r1, lsl #0x10
	strh r3, [r2], #2
	cmp ip, #0x2000
	mov r3, r1, lsr #0x10
	blo _027EB4B4
	ldr r2, _027EB53C ; =0x04804000
	ldr r3, _027EB548 ; =0x0000A5A5
	mov ip, #0
	b _027EB50C
_027EB4E0:
	ldrh r1, [r2]
	cmp r1, r3
	beq _027EB4F8
	cmp r0, #0x20
	add r0, r0, #1
	bhi _027EB514
_027EB4F8:
	mvn r1, r3
	mov r1, r1, lsl #0x10
	add ip, ip, #2
	add r2, r2, #2
	mov r3, r1, lsr #0x10
_027EB50C:
	cmp ip, #0x2000
	blo _027EB4E0
_027EB514:
	cmp r0, #0
	beq _027EB534
	ldr r0, _027EB54C ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r1, [r0, #0x3e]
	orr r1, r1, #2
	strh r1, [r0, #0x3e]
_027EB534:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_027EB53C: .word 0x04804000
_027EB540: .word 0x0000FFFF
_027EB544: .word 0x00005A5A
_027EB548: .word 0x0000A5A5
_027EB54C: .word 0x0380FFF4
	arm_func_end DiagMacMemory

	arm_func_start DiagBaseBand
DiagBaseBand: ; 0x027EB550
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r0, _027EB824 ; =0x0380FFF4
	mov r7, #0
	ldr r0, [r0]
	mov r6, #0
	add r0, r0, #0x500
	ldrh r0, [r0, #0xf8]
	mov r5, #0xff
	cmp r0, #5
	ldreq sl, _027EB828 ; =_027F74EA
	mvn r4, #0
	ldrne sl, _027EB82C ; =_027F751C
	b _027EB5A0
_027EB584:
	mov r0, r6
	mov r1, r5
	bl BBP_Write
	cmp r0, r4
	moveq r7, #1
	beq _027EB7FC
	add r6, r6, #1
_027EB5A0:
	cmp r6, #0x69
	blo _027EB584
	mov r5, #0
	mov r4, r5
	b _027EB5F0
_027EB5B4:
	mov r0, r4, lsl #1
	ldrh r0, [sl, r0]
	cmp r5, r0
	addeq r4, r4, #1
	beq _027EB5EC
	mov r0, r5
	bl BBP_Read
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	cmp r0, #0xff
	beq _027EB5EC
	cmp r7, #0x20
	add r7, r7, #1
	bhi _027EB7FC
_027EB5EC:
	add r5, r5, #1
_027EB5F0:
	cmp r5, #0x69
	blo _027EB5B4
	mov r5, #0
	mov r4, r5
_027EB600:
	mov r0, r5
	mov r1, r4
	bl BBP_Write
	add r5, r5, #1
	cmp r5, #0x69
	blo _027EB600
	mov r4, #0
	mov r5, r4
	b _027EB65C
_027EB624:
	mov r0, r5, lsl #1
	ldrh r0, [sl, r0]
	cmp r4, r0
	addeq r5, r5, #1
	beq _027EB658
	mov r0, r4
	bl BBP_Read
	mov r0, r0, lsl #0x10
	movs r0, r0, lsr #0x10
	beq _027EB658
	cmp r7, #0x20
	add r7, r7, #1
	bhi _027EB7FC
_027EB658:
	add r4, r4, #1
_027EB65C:
	cmp r4, #0x69
	blo _027EB624
	mov r4, #0x55
	mov r5, #0
_027EB66C:
	mov r0, r5
	mov r1, r4
	bl BBP_Write
	mvn r0, r4
	add r5, r5, #1
	mov r0, r0, lsl #0x10
	cmp r5, #0x69
	mov r4, r0, lsr #0x10
	blo _027EB66C
	mov r4, #0
	mov r6, r4
	mov r5, #0x55
	b _027EB6E4
_027EB6A0:
	mov r0, r6, lsl #1
	ldrh r0, [sl, r0]
	cmp r4, r0
	addeq r6, r6, #1
	beq _027EB6D8
	mov r0, r4
	bl BBP_Read
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	cmp r0, r5
	beq _027EB6D8
	cmp r7, #0x20
	add r7, r7, #1
	bhi _027EB7FC
_027EB6D8:
	mvn r0, r5
	and r5, r0, #0xff
	add r4, r4, #1
_027EB6E4:
	cmp r4, #0x69
	blo _027EB6A0
	mov r5, #0xff
	mov r4, #0
_027EB6F4:
	mov r0, r4
	mov r1, r5
	bl BBP_Write
	sub r0, r5, #1
	add r4, r4, #1
	mov r0, r0, lsl #0x10
	cmp r4, #0x69
	mov r5, r0, lsr #0x10
	blo _027EB6F4
	mov r4, #0
	mov r6, r4
	mov r5, #0xff
	b _027EB770
_027EB728:
	mov r0, r6, lsl #1
	ldrh r0, [sl, r0]
	cmp r4, r0
	addeq r6, r6, #1
	beq _027EB760
	mov r0, r4
	bl BBP_Read
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	cmp r0, r5
	beq _027EB760
	cmp r7, #0x20
	add r7, r7, #1
	bhi _027EB7FC
_027EB760:
	sub r0, r5, #1
	mov r0, r0, lsl #0x10
	add r4, r4, #1
	mov r5, r0, lsr #0x10
_027EB770:
	cmp r4, #0x69
	blo _027EB728
	mov r8, #0
	mov sb, r8
	mov r4, #1
	mov fp, r8
	b _027EB7F4
_027EB78C:
	mov r0, sb, lsl #1
	ldrh r0, [sl, r0]
	cmp r8, r0
	addeq sb, sb, #1
	beq _027EB7F0
	mov r6, r4
	mov r5, fp
	b _027EB7E8
_027EB7AC:
	mov r0, r8
	mov r1, r6
	bl BBP_Write
	mov r0, r8
	bl BBP_Read
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	cmp r0, r6
	beq _027EB7DC
	cmp r7, #0x20
	add r7, r7, #1
	bhi _027EB7FC
_027EB7DC:
	mov r0, r6, lsl #1
	and r6, r0, #0xff
	add r5, r5, #1
_027EB7E8:
	cmp r5, #9
	blo _027EB7AC
_027EB7F0:
	add r8, r8, #1
_027EB7F4:
	cmp r8, #0x69
	blo _027EB78C
_027EB7FC:
	cmp r7, #0
	beq _027EB81C
	ldr r0, _027EB824 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x300
	ldrh r1, [r0, #0x3e]
	orr r1, r1, #8
	strh r1, [r0, #0x3e]
_027EB81C:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027EB824: .word 0x0380FFF4
_027EB828: .word _027F74EA
_027EB82C: .word _027F751C
	arm_func_end DiagBaseBand
