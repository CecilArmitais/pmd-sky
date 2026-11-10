	.include "asm/macros.inc"
	.include "overlay_02_comment.inc"

	.text

	arm_func_start Dwci_CommentlInit
Dwci_CommentlInit: ; 0x02334C28
	ldr r0, _02334C38 ; =ov02_0235AA0C
	mov r1, #0
	strb r1, [r0]
	bx lr
	.align 2, 0
_02334C38: .word ov02_0235AA0C
	arm_func_end Dwci_CommentlInit

	arm_func_start Dwci_CommentlDispEx
Dwci_CommentlDispEx: ; 0x02334C3C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x10
	ldr r3, _02334CF8 ; =ov02_0235AA0C
	mov r7, r0
	ldrb r0, [r3]
	mov r6, r1
	mov r5, r2
	cmp r0, #0
	addne sp, sp, #0x10
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, _02334CFC ; =ov02_023530D0
	ldr r1, _02334D00 ; =GXS_LoadBG0Scr
	bl Dwci_CmnlLoadResource
	ldr r3, _02334D04 ; =0x01920000
	ldr r2, _02334D08 ; =0x04001010
	mov r0, #1
	mov r1, #0
	str r3, [r2]
	bl Dwci_FntlFormBgEx
	ldr r1, _02334D0C ; =ov02_0235AA98
	mov r4, r0
	ldr r0, [r1]
	mov r1, r7
	mov r2, r6
	mov r3, r5
	bl Dwci_MsglGetEx
	mov r5, r0
	bl Dwci_CmnlFontFlag
	mov r1, #0x40
	str r1, [sp]
	mov r1, #2
	str r1, [sp, #4]
	str r0, [sp, #8]
	str r5, [sp, #0xc]
	mov r0, r4
	mov r1, #0x14
	mov r2, #0
	mov r3, #0xd8
	bl Dwci_FntlDrawRect
	mov r0, r4
	bl Dwci_FntlRenewBg
	mov r0, #1
	ldr r1, _02334CF8 ; =ov02_0235AA0C
	strb r0, [r1]
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02334CF8: .word ov02_0235AA0C
_02334CFC: .word ov02_023530D0
_02334D00: .word GXS_LoadBG0Scr
_02334D04: .word 0x01920000
_02334D08: .word 0x04001010
_02334D0C: .word ov02_0235AA98
	arm_func_end Dwci_CommentlDispEx

	arm_func_start Dwci_CommentlDelete
Dwci_CommentlDelete: ; 0x02334D10
	stmdb sp!, {r3, lr}
	ldr r0, _02334D44 ; =ov02_0235AA0C
	ldrb r0, [r0]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #1
	bl Dwci_FntlDeleteBgLcd
	ldr r0, _02334D44 ; =ov02_0235AA0C
	mov r1, #0
	strb r1, [r0]
	mov r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_02334D44: .word ov02_0235AA0C
	arm_func_end Dwci_CommentlDelete
