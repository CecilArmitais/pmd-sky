	.include "asm/macros.inc"
	.include "asm/include/wl_WlCmdIf_wram.inc"

	.text

	arm_func_start RequestCmdTask
RequestCmdTask: ; 0x037F8A88
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r4, _037F8D38 ; =0x0380FFF4
	mov r3, #0
	ldr r2, [r4]
	mov r6, r3
	add r0, r2, #0x24
	add r5, r0, #0x400
	ldrh r0, [r5, #4]
	cmp r0, #0
	bne _037F8D30
	ldr r0, [r2, #0x200]
	sub r2, r3, #1
	str r0, [r5]
	cmp r0, r2
	beq _037F8D30
	ldr r2, [r4]
	ldrh r4, [r0, #0xe]
	add ip, r2, #0x300
	ldrh r2, [ip, #0x3e]
	add r4, r0, r4, lsl #1
	cmp r2, #0
	movne r0, #1
	strneh r0, [r4, #0x12]
	movne r0, #6
	strneh r0, [r4, #0x14]
	bne _037F8CE8
	ldrh r7, [r0, #0xc]
	ldrh r2, [r4, #0x10]
	cmp r7, r2
	movne r0, #0xd
	strneh r0, [r4, #0x14]
	bne _037F8CE8
	and r2, r7, #0xff00
	cmp r2, #0x100
	bgt _037F8B24
	bge _037F8B70
	cmp r2, #0
	beq _037F8B40
	b _037F8C50
_037F8B24:
	cmp r2, #0x200
	bgt _037F8B34
	beq _037F8B90
	b _037F8C50
_037F8B34:
	cmp r2, #0x300
	beq _037F8C3C
	b _037F8C50
_037F8B40:
	ldrh r6, [r5, #4]
	ldr r1, _037F8D3C ; =_027F7648
	tst r6, #1
	and r2, r7, #0xff
	mov r6, #1
	mov lr, #0xb
	movne r3, #2
	bne _037F8C58
	ldrh r7, [ip, #0x4c]
	cmp r7, #0x20
	movlo r3, r6
	b _037F8C58
_037F8B70:
	ldrh r6, [ip, #0x4c]
	ldr r1, _037F8D40 ; =_027F75C0
	cmp r6, #0x40
	and r2, r7, #0xff
	mov r6, #2
	mov lr, #5
	movne r3, #1
	b _037F8C58
_037F8B90:
	and r2, r7, #0xff
	cmp r2, #0x40
	bhs _037F8BB8
	ldrh r1, [ip, #0x4c]
	mov r6, #4
	cmp r1, #0x10
	ldr r1, _037F8D44 ; =_027F77B0
	movlo r3, #1
	mov lr, #0x17
	b _037F8C58
_037F8BB8:
	cmp r2, #0x80
	bhs _037F8BE8
	ldrh r1, [ip, #0x4c]
	mov r6, #8
	cmp r1, #0x40
	sub r1, r2, #0x40
	mov r2, r1, lsl #0x10
	ldr r1, _037F8D48 ; =_027F7618
	movne r3, #1
	mov r2, r2, lsr #0x10
	mov lr, #6
	b _037F8C58
_037F8BE8:
	ldrh r1, [ip, #0x4c]
	cmp r2, #0xc0
	bhs _037F8C18
	cmp r1, #0x10
	sub r1, r2, #0x80
	mov r2, r1, lsl #0x10
	ldr r1, _037F8D4C ; =_027F76F8
	movlo r3, #1
	mov r2, r2, lsr #0x10
	mov r6, #0x10
	mov lr, #0x17
	b _037F8C58
_037F8C18:
	cmp r1, #0x10
	sub r1, r2, #0xc0
	mov r2, r1, lsl #0x10
	ldr r1, _037F8D50 ; =_027F75E8
	movlo r3, #1
	mov r2, r2, lsr #0x10
	mov r6, #0x20
	mov lr, #6
	b _037F8C58
_037F8C3C:
	ldr r1, _037F8D54 ; =_027F76A0
	and r2, r7, #0xff
	mov r6, #0x40
	mov lr, #0xb
	b _037F8C58
_037F8C50:
	mov r2, #1
	mov lr, #0
_037F8C58:
	cmp r2, lr
	movhi r3, #3
	bhi _037F8C88
	mov lr, r2, lsl #3
	ldrh r7, [r0, #0xe]
	ldrh ip, [r1, lr]
	cmp r7, ip
	addhs ip, r1, lr
	ldrhsh lr, [r4, #0x12]
	ldrhsh ip, [ip, #2]
	cmphs lr, ip
	movlo r3, #4
_037F8C88:
	cmp r3, #0
	movne r0, #1
	strneh r0, [r4, #0x12]
	strneh r3, [r4, #0x14]
	bne _037F8CE8
	ldrh r3, [r5, #4]
	add r1, r1, r2, lsl #3
	orr r2, r3, r6
	strh r2, [r5, #4]
	ldr r2, [r1, #4]
	add r1, r4, #0x10
	mov lr, pc
	bx r2
_037F8CBC:
	strh r0, [r4, #0x14]
	ldrh r0, [r4, #0x14]
	cmp r0, #0x80
	beq _037F8D30
	cmp r0, #0x81
	bne _037F8CE8
	ldrh r1, [r5, #4]
	mvn r0, r6
	and r0, r1, r0
	strh r0, [r5, #4]
	b _037F8D0C
_037F8CE8:
	ldrh r1, [r5, #4]
	mvn r0, r6
	and r0, r1, r0
	strh r0, [r5, #4]
	ldr r0, _037F8D38 ; =0x0380FFF4
	ldr r1, [r5]
	ldr r0, [r0]
	add r0, r0, #0x200
	bl SendMessageToWmDirect
_037F8D0C:
	ldr r0, _037F8D38 ; =0x0380FFF4
	ldr r0, [r0]
	add r0, r0, #0x200
	ldrh r0, [r0, #8]
	cmp r0, #0
	beq _037F8D30
	mov r0, #2
	mov r1, #0xb
	bl AddTask
_037F8D30:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_037F8D38: .word 0x0380FFF4
_037F8D3C: .word _027F7648
_037F8D40: .word _027F75C0
_037F8D44: .word _027F77B0
_037F8D48: .word _027F7618
_037F8D4C: .word _027F76F8
_037F8D50: .word _027F75E8
_037F8D54: .word _027F76A0
	arm_func_end RequestCmdTask

	arm_func_start SendMessageToWmDirect
SendMessageToWmDirect: ; 0x037F8D58
	stmdb sp!, {r3, r4, r5, lr}
	ldr r2, _037F8DDC ; =0x0380FFF4
	mov r5, r0
	ldr r3, [r2]
	mov r4, r1
	add r2, r3, #0x100
	ldrh r2, [r2, #0xfc]
	cmp r2, #0
	beq _037F8D98
	mov r2, r4
	add r1, r3, #0x1f4
	bl MoveHeapBuf
	mov r0, #2
	mov r1, #0x13
	bl AddTask
	b _037F8DD4
_037F8D98:
	ldr r0, [r3, #0x304]
	mov r2, #0
	bl OS_SendMessage
	cmp r0, #0
	beq _037F8DBC
	mov r0, r5
	mov r1, r4
	bl DeleteHeapBuf
	b _037F8DD4
_037F8DBC:
	ldr r1, _037F8DDC ; =0x0380FFF4
	mov r0, r5
	ldr r1, [r1]
	mov r2, r4
	add r1, r1, #0x1f4
	bl MoveHeapBuf
_037F8DD4:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037F8DDC: .word 0x0380FFF4
	arm_func_end SendMessageToWmDirect
