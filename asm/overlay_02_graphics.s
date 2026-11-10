	.include "asm/macros.inc"
	.include "overlay_02_graphics.inc"

	.text

	arm_func_start Dwci_GXlVisible
Dwci_GXlVisible: ; 0x0234E3D0
	cmp r0, #1
	bne _0234E3FC
	ldr r3, _0234E420 ; =0x04001000
	ldr r2, [r3]
	ldr r0, [r3]
	and ip, r2, #0x1f00
	bic r2, r0, #0x1f00
	orr r0, r1, ip, lsr #8
	orr r0, r2, r0, lsl #8
	str r0, [r3]
	bx lr
_0234E3FC:
	mov r3, #0x4000000
	ldr r2, [r3]
	ldr r0, [r3]
	and ip, r2, #0x1f00
	bic r2, r0, #0x1f00
	orr r0, r1, ip, lsr #8
	orr r0, r2, r0, lsl #8
	str r0, [r3]
	bx lr
	.align 2, 0
_0234E420: .word 0x04001000
	arm_func_end Dwci_GXlVisible

	arm_func_start Dwci_GXlInvisible
Dwci_GXlInvisible: ; 0x0234E424
	cmp r0, #1
	bne _0234E454
	ldr r3, _0234E47C ; =0x04001000
	mvn r0, r1
	ldr r2, [r3]
	ldr r1, [r3]
	and r2, r2, #0x1f00
	bic r1, r1, #0x1f00
	and r0, r0, r2, lsr #8
	orr r0, r1, r0, lsl #8
	str r0, [r3]
	bx lr
_0234E454:
	mov r3, #0x4000000
	ldr r0, [r3]
	ldr r2, [r3]
	and ip, r0, #0x1f00
	mvn r0, r1
	bic r1, r2, #0x1f00
	and r0, r0, ip, lsr #8
	orr r0, r1, r0, lsl #8
	str r0, [r3]
	bx lr
	.align 2, 0
_0234E47C: .word 0x04001000
	arm_func_end Dwci_GXlInvisible

	arm_func_start Dwci_GXlSetWndPosition
Dwci_GXlSetWndPosition: ; 0x0234E480
	cmp r0, #1
	bne _0234E508
	cmp r1, #0
	ldrh r0, [r2]
	ldrh r3, [r2, #2]
	bne _0234E4D0
	ldrh r1, [r2, #4]
	ldrh ip, [r2, #6]
	mov r2, r0, lsl #8
	mov r0, r3, lsl #8
	and r3, r2, #0xff00
	and r1, r1, #0xff
	orr r3, r3, r1
	ldr r2, _0234E588 ; =0x04001040
	and r1, r0, #0xff00
	and r0, ip, #0xff
	strh r3, [r2]
	orr r0, r1, r0
	strh r0, [r2, #4]
	bx lr
_0234E4D0:
	ldrh r1, [r2, #4]
	ldrh ip, [r2, #6]
	mov r2, r0, lsl #8
	mov r0, r3, lsl #8
	and r3, r2, #0xff00
	and r1, r1, #0xff
	orr r3, r3, r1
	ldr r2, _0234E58C ; =0x04001042
	and r1, r0, #0xff00
	and r0, ip, #0xff
	strh r3, [r2]
	orr r0, r1, r0
	strh r0, [r2, #4]
	bx lr
_0234E508:
	cmp r1, #0
	ldrh r0, [r2]
	ldrh r3, [r2, #2]
	bne _0234E550
	ldrh r1, [r2, #4]
	ldrh ip, [r2, #6]
	mov r2, r0, lsl #8
	mov r0, r3, lsl #8
	and r3, r2, #0xff00
	and r1, r1, #0xff
	orr r3, r3, r1
	ldr r2, _0234E590 ; =0x04000040
	and r1, r0, #0xff00
	and r0, ip, #0xff
	strh r3, [r2]
	orr r0, r1, r0
	strh r0, [r2, #4]
	bx lr
_0234E550:
	ldrh r1, [r2, #4]
	ldrh ip, [r2, #6]
	mov r2, r0, lsl #8
	mov r0, r3, lsl #8
	and r3, r2, #0xff00
	and r1, r1, #0xff
	orr r3, r3, r1
	ldr r2, _0234E594 ; =0x04000042
	and r1, r0, #0xff00
	and r0, ip, #0xff
	strh r3, [r2]
	orr r0, r1, r0
	strh r0, [r2, #4]
	bx lr
	.align 2, 0
_0234E588: .word 0x04001040
_0234E58C: .word 0x04001042
_0234E590: .word 0x04000040
_0234E594: .word 0x04000042
	arm_func_end Dwci_GXlSetWndPosition

	arm_func_start Dwci_GXlSetWndPlane
Dwci_GXlSetWndPlane: ; 0x0234E598
	cmp r1, #3
	addls pc, pc, r1, lsl #2
	bx lr
_0234E5A4: ; jump table
	b _0234E5B4 ; case 0
	b _0234E604 ; case 1
	b _0234E654 ; case 2
	b _0234E6A4 ; case 3
_0234E5B4:
	cmp r0, #1
	bne _0234E5E0
	ldr r0, _0234E6F4 ; =0x04001048
	cmp r3, #0
	ldrh r0, [r0]
	bic r0, r0, #0x3f
	orr r1, r0, r2
	ldr r0, _0234E6F4 ; =0x04001048
	orrne r1, r1, #0x20
	strh r1, [r0]
	bx lr
_0234E5E0:
	ldr r0, _0234E6F8 ; =0x04000048
	cmp r3, #0
	ldrh r0, [r0]
	bic r0, r0, #0x3f
	orr r1, r0, r2
	ldr r0, _0234E6F8 ; =0x04000048
	orrne r1, r1, #0x20
	strh r1, [r0]
	bx lr
_0234E604:
	cmp r0, #1
	bne _0234E630
	ldr r0, _0234E6F4 ; =0x04001048
	cmp r3, #0
	ldrh r0, [r0]
	bic r0, r0, #0x3f00
	orr r1, r0, r2, lsl #8
	ldr r0, _0234E6F4 ; =0x04001048
	orrne r1, r1, #0x2000
	strh r1, [r0]
	bx lr
_0234E630:
	ldr r0, _0234E6F8 ; =0x04000048
	cmp r3, #0
	ldrh r0, [r0]
	bic r0, r0, #0x3f00
	orr r1, r0, r2, lsl #8
	ldr r0, _0234E6F8 ; =0x04000048
	orrne r1, r1, #0x2000
	strh r1, [r0]
	bx lr
_0234E654:
	cmp r0, #1
	bne _0234E680
	ldr r0, _0234E6FC ; =0x0400104A
	cmp r3, #0
	ldrh r0, [r0]
	bic r0, r0, #0x3f00
	orr r1, r0, r2, lsl #8
	ldr r0, _0234E6FC ; =0x0400104A
	orrne r1, r1, #0x2000
	strh r1, [r0]
	bx lr
_0234E680:
	ldr r0, _0234E700 ; =0x0400004A
	cmp r3, #0
	ldrh r0, [r0]
	bic r0, r0, #0x3f00
	orr r1, r0, r2, lsl #8
	ldr r0, _0234E700 ; =0x0400004A
	orrne r1, r1, #0x2000
	strh r1, [r0]
	bx lr
_0234E6A4:
	cmp r0, #1
	bne _0234E6D0
	ldr r0, _0234E6FC ; =0x0400104A
	cmp r3, #0
	ldrh r0, [r0]
	bic r0, r0, #0x3f
	orr r1, r0, r2
	ldr r0, _0234E6FC ; =0x0400104A
	orrne r1, r1, #0x20
	strh r1, [r0]
	bx lr
_0234E6D0:
	ldr r0, _0234E700 ; =0x0400004A
	cmp r3, #0
	ldrh r0, [r0]
	bic r0, r0, #0x3f
	orr r1, r0, r2
	ldr r0, _0234E700 ; =0x0400004A
	orrne r1, r1, #0x20
	strh r1, [r0]
	bx lr
	.align 2, 0
_0234E6F4: .word 0x04001048
_0234E6F8: .word 0x04000048
_0234E6FC: .word 0x0400104A
_0234E700: .word 0x0400004A
	arm_func_end Dwci_GXlSetWndPlane
