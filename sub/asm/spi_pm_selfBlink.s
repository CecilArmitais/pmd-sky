	.include "asm/macros.inc"
	.include "asm/include/spi_pm_selfBlink.inc"

	.text

	arm_func_start PM_SelfBlinkProc
PM_SelfBlinkProc: ; 0x038050FC
	stmdb sp!, {r4, r5, r6, lr}
	ldr r1, _03805210 ; =_03809E80
	ldr r3, [r1, #4]
	cmp r3, #0
	bne _03805138
	mov r2, #1
	mov r3, r2
	mov r0, #3
	mov r1, #0x66
	bl SPIi_SetEntry
	cmp r0, #0
	beq _03805208
	mov r0, #1
	bl PM_SetLEDPattern
	b _03805208
_03805138:
	cmp r3, #4
	bge _03805164
	ldr r0, _03805214 ; =PMi_LEDStatus
	ldr r0, [r0]
	cmp r3, r0
	beq _03805208
	mov r0, #3
	mov r1, #0x66
	mov r2, #1
	bl SPIi_SetEntry
	b _03805208
_03805164:
	sub r2, r3, #4
	mov r0, #0xc
	mul r4, r2, r0
	ldr r5, _03805218 ; =_03807570
	ldr r0, [r1]
	add r6, r5, r4
	ldrh r1, [r6, #0xa]
	bl _u32_div_f
	mov r1, #0
	mov r3, r1, lsr r0
	ldr ip, [r6, #4]
	mov r2, #0x80000000
	rsb r1, r0, #0x20
	orr r3, r3, r2, lsl r1
	sub r1, r0, #0x20
	and ip, ip, r2, lsr r0
	orr r3, r3, r2, lsr r1
	ldr r0, [r5, r4]
	cmp ip, #0
	and r0, r0, r3
	cmpeq r0, #0
	movne r3, #1
	ldrh r2, [r6, #8]
	ldrh r1, [r6, #0xa]
	ldr r0, _03805210 ; =_03809E80
	mul r1, r2, r1
	ldr r2, [r0]
	moveq r3, #2
	add r2, r2, #1
	cmp r2, r1
	str r2, [r0]
	movhs r1, #0
	strhs r1, [r0]
	ldr r0, _03805214 ; =PMi_LEDStatus
	ldr r0, [r0]
	cmp r3, r0
	beq _03805208
	mov r0, #3
	mov r1, #0x66
	mov r2, #1
	bl SPIi_SetEntry
_03805208:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_03805210: .word _03809E80
_03805214: .word PMi_LEDStatus
_03805218: .word _03807570
	arm_func_end PM_SelfBlinkProc

	arm_func_start PM_SetLEDPattern
PM_SetLEDPattern: ; 0x0380521C
	cmp r0, #0xf
	ldrle r1, _03805234 ; =_03809E80
	movle r2, #0
	strle r0, [r1, #4]
	strle r2, [r1]
	bx lr
	.align 2, 0
_03805234: .word _03809E80
	arm_func_end PM_SetLEDPattern

	arm_func_start PM_GetLEDPattern
PM_GetLEDPattern: ; 0x03805238
	ldr r0, _03805244 ; =_03809E80
	ldr r0, [r0, #4]
	bx lr
	.align 2, 0
_03805244: .word _03809E80
	arm_func_end PM_GetLEDPattern
