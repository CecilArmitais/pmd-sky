	.include "asm/macros.inc"
	.include "overlay_02_effect.inc"

	.text

	arm_func_start DWCi_EFFlInit
DWCi_EFFlInit: ; 0x0234D860
	stmdb sp!, {r3, lr}
	mov r0, #0x18
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	ldr r2, _0234D89C ; =MemEffect
	mov r1, #0x3f
	str r0, [r2]
	ldr r0, _0234D8A0 ; =0x04000050
	mov r2, #0x10
	bl G2x_SetBlendBrightness_
	ldr r0, _0234D8A4 ; =0x04001050
	mov r1, #0x3f
	mov r2, #0x10
	bl G2x_SetBlendBrightness_
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234D89C: .word MemEffect
_0234D8A0: .word 0x04000050
_0234D8A4: .word 0x04001050
	arm_func_end DWCi_EFFlInit

	arm_func_start DWCi_EFFlEnd
DWCi_EFFlEnd: ; 0x0234D8A8
	ldr ip, _0234D8B4 ; =DWCi_HEAPlFree_
	ldr r0, _0234D8B8 ; =MemEffect
	bx ip
	.align 2, 0
_0234D8B4: .word DWCi_HEAPlFree_
_0234D8B8: .word MemEffect
	arm_func_end DWCi_EFFlEnd

	arm_func_start DWCi_EFFlCheck
DWCi_EFFlCheck: ; 0x0234D8BC
	cmp r0, #1
	ldreq r0, _0234D8DC ; =MemEffect
	ldreq r0, [r0]
	ldrne r0, _0234D8DC ; =MemEffect
	ldrne r0, [r0]
	addne r0, r0, #0xc
	ldrb r0, [r0, #9]
	bx lr
	.align 2, 0
_0234D8DC: .word MemEffect
	arm_func_end DWCi_EFFlCheck

	arm_func_start DWCi_EFFlFade
DWCi_EFFlFade: ; 0x0234D8E0
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	ldr r4, _0234D9A4 ; =ov02_02352F1C
	mov r5, r0
	ldrb r0, [r4, #0xb]
	ldrb r6, [r4, #8]
	ldrb lr, [r4, #9]
	strb r0, [sp, #3]
	cmp r1, #1
	ldreq r0, _0234D9A8 ; =MemEffect
	strb r6, [sp]
	ldreq r6, [r0]
	ldrne r0, _0234D9A8 ; =MemEffect
	ldrb ip, [r4, #0xa]
	ldrne r0, [r0]
	mov r4, r3
	addne r6, r0, #0xc
	ldrb r0, [r6, #9]
	strb lr, [sp, #1]
	strb ip, [sp, #2]
	cmp r0, #0
	addne sp, sp, #4
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, pc}
	cmp r1, #1
	add r0, sp, #0
	mov r1, r2
	bne _0234D960
	ldrsb r2, [r0, r5]
	ldr r0, _0234D9AC ; =0x04001050
	bl G2x_SetBlendBrightness_
	b _0234D96C
_0234D960:
	ldrsb r2, [r0, r5]
	ldr r0, _0234D9B0 ; =0x04000050
	bl G2x_SetBlendBrightness_
_0234D96C:
	ldr r1, _0234D9B4 ; =taskFade
	mov r2, r6
	mov r0, #1
	mov r3, #0xc8
	bl DWCi_TSKlForm
	str r0, [r6]
	mov r0, #0
	strh r0, [r6, #4]
	strb r5, [r6, #8]
	strh r4, [r6, #6]
	mov r0, #1
	strb r0, [r6, #9]
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_0234D9A4: .word ov02_02352F1C
_0234D9A8: .word MemEffect
_0234D9AC: .word 0x04001050
_0234D9B0: .word 0x04000050
_0234D9B4: .word taskFade
	arm_func_end DWCi_EFFlFade

	arm_func_start taskFade
taskFade: ; 0x0234D9B8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #8
	ldr r2, _0234DAD0 ; =ov02_02352F1C
	mov r4, r1
	ldrsh r1, [r4, #4]
	ldrb sb, [r2, #4]
	ldrb r8, [r2, #5]
	ldrb r7, [r2, #6]
	ldrb r6, [r2, #7]
	ldrb lr, [r2]
	ldrb ip, [r2, #1]
	ldrb r3, [r2, #2]
	ldrb r2, [r2, #3]
	add r1, r1, #1
	mov r5, r0
	strh r1, [r4, #4]
	ldrsh r0, [r4, #4]
	ldrh r1, [r4, #6]
	strb sb, [sp, #4]
	mov r0, r0, lsl #4
	strb r8, [sp, #5]
	strb r7, [sp, #6]
	strb r6, [sp, #7]
	strb lr, [sp]
	strb ip, [sp, #1]
	strb r3, [sp, #2]
	strb r2, [sp, #3]
	bl FX_DivS32
	ldrb r3, [r4, #8]
	add r2, sp, #4
	mov r1, r0
	ldrb r0, [r2, r3]
	tst r0, #1
	rsbne r1, r1, #0x10
	tst r0, #0x10
	ldr r0, _0234DAD4 ; =MemEffect
	rsbne r1, r1, #0
	ldr r0, [r0]
	cmp r4, r0
	bne _0234DA64
	ldr r0, _0234DAD8 ; =0x04001050
	bl G2x_ChangeBlendBrightness_
	b _0234DA6C
_0234DA64:
	ldr r0, _0234DADC ; =0x04000050
	bl G2x_ChangeBlendBrightness_
_0234DA6C:
	ldrsh r1, [r4, #4]
	ldrh r0, [r4, #6]
	cmp r1, r0
	addlt sp, sp, #8
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldr r0, _0234DAD4 ; =MemEffect
	ldrb r2, [r4, #8]
	ldr r0, [r0]
	add r1, sp, #0
	cmp r4, r0
	bne _0234DAA8
	ldrsb r1, [r1, r2]
	ldr r0, _0234DAD8 ; =0x04001050
	bl G2x_ChangeBlendBrightness_
	b _0234DAB4
_0234DAA8:
	ldrsb r1, [r1, r2]
	ldr r0, _0234DADC ; =0x04000050
	bl G2x_ChangeBlendBrightness_
_0234DAB4:
	mov r2, #0
	mov r1, r5
	mov r0, #1
	strb r2, [r4, #9]
	bl DWCi_TSKlDelete
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_0234DAD0: .word ov02_02352F1C
_0234DAD4: .word MemEffect
_0234DAD8: .word 0x04001050
_0234DADC: .word 0x04000050
	arm_func_end taskFade

	arm_func_start DWCi_EFFlWait
DWCi_EFFlWait: ; 0x0234DAE0
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _0234DB30 ; =MemEffect
	mov r5, r0
	ldr r4, [r1]
	ldrb r0, [r4, #9]
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, _0234DB34 ; =taskWait
	mov r2, r4
	mov r0, #1
	mov r3, #0xc8
	bl DWCi_TSKlForm
	str r0, [r4]
	mov r0, #0
	strh r0, [r4, #4]
	strh r5, [r4, #6]
	mov r0, #1
	strb r0, [r4, #9]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0234DB30: .word MemEffect
_0234DB34: .word taskWait
	arm_func_end DWCi_EFFlWait

	arm_func_start taskWait
taskWait: ; 0x0234DB38
	stmdb sp!, {r3, lr}
	ldrsh r2, [r1, #4]
	add r2, r2, #1
	strh r2, [r1, #4]
	ldrsh r3, [r1, #4]
	ldrh r2, [r1, #6]
	cmp r3, r2
	ldmltia sp!, {r3, pc}
	mov r2, #0
	strb r2, [r1, #9]
	mov r1, r0
	mov r0, #1
	bl DWCi_TSKlDelete
	ldmia sp!, {r3, pc}
	arm_func_end taskWait
