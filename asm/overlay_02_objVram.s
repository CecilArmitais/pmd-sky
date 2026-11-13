	.include "asm/macros.inc"
	.include "overlay_02_objVram.inc"

	.text

	arm_func_start Dwci_OvrlInit
Dwci_OvrlInit: ; 0x0234F324
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov r0, #0x340
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	ldr r4, _0234F3E0 ; =ov02_0235ABB0
	mov sb, #0
	mov sl, sb
	str r0, [r4]
	mov r8, #0x20
	mov r7, #0xc
	mov r6, #0x300
	mov r5, #0x400
_0234F354:
	ldr r1, [r4]
	mov r0, r8
	mov r2, r7
	add r1, r1, sl
	bl Dwci_QuelFormEx
	ldr r1, [r4]
	add r1, r1, sl
	str r0, [r1, #0x19c]
	bl DWCi_LSTlForm
	ldr r1, [r4]
	add r1, r1, sl
	str r0, [r1, #0x198]
	ldr r0, [r4]
	add r0, r0, sl
	add r0, r0, #0x100
	strh r6, [r0, #0x88]
	ldr r0, [r4]
	add r0, r0, sl
	add r0, r0, #0x100
	strh r5, [r0, #0x94]
	ldr r0, [r4]
	add r1, r0, sl
	ldr r0, [r1, #0x198]
	add r1, r1, #0x180
	bl DWCi_LSTlPushFront
	ldr r0, [r4]
	add r1, r0, sl
	ldr r0, [r1, #0x198]
	add r1, r1, #0x18c
	bl DWCi_LSTlPushBack
	add sb, sb, #1
	cmp sb, #2
	add sl, sl, #0x1a0
	blt _0234F354
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_0234F3E0: .word ov02_0235ABB0
	arm_func_end Dwci_OvrlInit

	arm_func_start Dwci_OvrlAlloc
Dwci_OvrlAlloc: ; 0x0234F3E4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov r5, r0
	mov r0, #0x1a0
	mul sb, r5, r0
	ldr r0, _0234F558 ; =ov02_0235ABB0
	mov r6, r1
	ldr r0, [r0]
	mov sl, r2
	add r0, r0, sb
	ldr r0, [r0, #0x19c]
	mov r4, r3
	bl Dwci_QuelPopBack
	add r1, r6, #3
	bic r1, r1, #3
	mov r6, r0
	mov r8, r1, asr #2
	mov r0, #1
	strh r8, [r6, #0xa]
	bl OS_DisableIrqMask
	mov r7, r0
	cmp sl, #0
	mov r0, #0x1a0
	beq _0234F4C0
	ldr r1, _0234F558 ; =ov02_0235ABB0
	ldr r1, [r1]
	mla r0, r5, r0, r1
	add r5, r0, #0x180
	add r0, r0, #0x18c
	cmp r5, r0
	beq _0234F4A0
	add r0, r1, sb
	add r1, r0, #0x18c
_0234F464:
	ldr r0, [r5, #4]
	ldrh sl, [r5, #8]
	ldrh r3, [r5, #0xa]
	ldrh r2, [r0, #8]
	add sl, sl, r3
	add r3, sl, r8
	cmp r3, r2
	bgt _0234F494
	mov r1, r6
	strh sl, [r6, #8]
	bl DWCi_LSTlInsert
	b _0234F4A0
_0234F494:
	mov r5, r0
	cmp r0, r1
	bne _0234F464
_0234F4A0:
	ldr r0, _0234F558 ; =ov02_0235ABB0
	ldr r0, [r0]
	add r0, r0, sb
	add r0, r0, #0x18c
	cmp r5, r0
	bne _0234F540
	bl OS_Terminate
	b _0234F540
_0234F4C0:
	ldr r1, _0234F558 ; =ov02_0235ABB0
	ldr r1, [r1]
	mla r0, r5, r0, r1
	add r5, r0, #0x18c
	add r0, r0, #0x180
	cmp r5, r0
	beq _0234F524
	add r0, r1, sb
	add r0, r0, #0x180
_0234F4E4:
	ldr sl, [r5]
	ldrh r3, [r5, #8]
	ldrh r2, [sl, #8]
	ldrh r1, [sl, #0xa]
	sub r3, r3, r8
	add r1, r2, r1
	cmp r3, r1
	blt _0234F518
	mov r0, r5
	mov r1, r6
	strh r3, [r6, #8]
	bl DWCi_LSTlInsert
	b _0234F524
_0234F518:
	mov r5, sl
	cmp sl, r0
	bne _0234F4E4
_0234F524:
	ldr r0, _0234F558 ; =ov02_0235ABB0
	ldr r0, [r0]
	add r0, r0, sb
	add r0, r0, #0x180
	cmp r5, r0
	bne _0234F540
	bl OS_Terminate
_0234F540:
	ldrh r1, [r6, #8]
	mov r0, r7
	str r1, [r4]
	bl OS_EnableIrqMask
	mov r0, r6
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_0234F558: .word ov02_0235ABB0
	arm_func_end Dwci_OvrlAlloc

	arm_func_start Dwci_OvrlFree
Dwci_OvrlFree: ; 0x0234F55C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, #0
	bl DWCi_LSTlErase
	ldr r0, _0234F598 ; =ov02_0235ABB0
	ldr r1, [r0]
	add r0, r1, #0x1a0
	cmp r5, r0
	movhs r4, #1
	mov r0, #0x1a0
	mla r0, r4, r0, r1
	ldr r0, [r0, #0x19c]
	mov r1, r5
	bl Dwci_QuelPushBack
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0234F598: .word ov02_0235ABB0
	arm_func_end Dwci_OvrlFree
