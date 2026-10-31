	.include "asm/macros.inc"
	.include "asm/include/wl_TaskMan.inc"

	.text

	arm_func_start InitializeTask
InitializeTask: ; 0x027E8BC4
	stmdb sp!, {r4, lr}
	ldr r0, _027E8C44 ; =0x0380FFF4
	mov r3, #0
	ldr lr, [r0]
	ldr r2, _027E8C48 ; =0x0000FFFF
	strh r3, [lr, #0x10]
	strh r3, [lr, #0x12]
_027E8BE0:
	add r0, lr, r3, lsl #1
	strh r2, [r0, #8]
	ldrh r0, [r0, #8]
	mov r1, r3, lsl #1
	add r3, r3, #1
	strh r0, [lr, r1]
	cmp r3, #4
	blo _027E8BE0
	ldr ip, _027E8C48 ; =0x0000FFFF
	mov r4, #0
	ldr r1, _027E8C4C ; =_027F723C
	mov r2, r4
_027E8C10:
	add r3, lr, r4, lsl #3
	strh ip, [r3, #0xbc]
	ldr r0, [r1, r4, lsl #2]
	strh r2, [r3, #0xbe]
	add r4, r4, #1
	str r0, [r3, #0xc0]
	cmp r4, #0x18
	blo _027E8C10
	mov r0, #3
	mov r1, #0xc
	bl AddTask
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E8C44: .word 0x0380FFF4
_027E8C48: .word 0x0000FFFF
_027E8C4C: .word _027F723C
	arm_func_end InitializeTask
