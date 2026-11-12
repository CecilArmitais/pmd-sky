	.include "asm/macros.inc"
	.include "overlay_02_message.inc"

	.text

	arm_func_start Dwci_MsglInit
Dwci_MsglInit: ; 0x02338E88
	stmdb sp!, {r3, lr}
	mov r0, #0x64
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	mov r1, r0
	ldr r3, _02338EC0 ; =ov02_0235AA8C
	mov r0, #8
	mov r2, #0xc
	str r1, [r3]
	bl Dwci_QuelFormEx
	ldr r1, _02338EC0 ; =ov02_0235AA8C
	ldr r1, [r1]
	str r0, [r1, #0x60]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02338EC0: .word ov02_0235AA8C
	arm_func_end Dwci_MsglInit

	arm_func_start Dwci_MsglEnd
Dwci_MsglEnd: ; 0x02338EC4
	ldr ip, _02338ED0 ; =DWCi_HEAPlFree_
	ldr r0, _02338ED4 ; =ov02_0235AA8C
	bx ip
	.align 2, 0
_02338ED0: .word DWCi_HEAPlFree_
_02338ED4: .word ov02_0235AA8C
	arm_func_end Dwci_MsglEnd

	arm_func_start Dwci_MsglRead
Dwci_MsglRead: ; 0x02338ED8
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _02338F2C ; =ov02_0235AA8C
	mov r5, r0
	ldr r0, [r1]
	ldr r0, [r0, #0x60]
	bl Dwci_QuelPopBack
	mov r4, r0
	add r1, sp, #0
	mov r0, r5
	mov r2, #4
	bl Dwci_ArclReadEx
	add r2, r0, #0x20
	str r0, [r4, #8]
	add r0, r2, #0x10
	str r0, [r4]
	ldr r1, [r2, #4]
	mov r0, r4
	add r1, r2, r1
	add r1, r1, #8
	str r1, [r4, #4]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02338F2C: .word ov02_0235AA8C
	arm_func_end Dwci_MsglRead

	arm_func_start Dwci_MsglRelease
Dwci_MsglRelease: ; 0x02338F30
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #8]
	bl Dwci_ArclRelease
	ldr r0, _02338F58 ; =ov02_0235AA8C
	mov r1, r4
	ldr r0, [r0]
	ldr r0, [r0, #0x60]
	bl Dwci_QuelPushBack
	ldmia sp!, {r4, pc}
	.align 2, 0
_02338F58: .word ov02_0235AA8C
	arm_func_end Dwci_MsglRelease

	arm_func_start Dwci_MsglGet
Dwci_MsglGet: ; 0x02338F5C
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	ldmia r0, {r2, r3}
	ldr r0, [r2, r1, lsl #2]
	add r0, r3, r0
	bx lr
	arm_func_end Dwci_MsglGet

	arm_func_start Dwci_MsglGetEx
Dwci_MsglGetEx: ; 0x02338F74
	stmdb sp!, {r3, lr}
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	ldmia r0, {ip, lr}
	ldr r0, [ip, r1, lsl #2]
	cmp r2, #0
	add r0, lr, r0
	addge r3, r3, #0x30
	movge r1, r2, lsl #1
	strgeh r3, [r0, r1]
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_MsglGetEx
