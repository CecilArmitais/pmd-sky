	.include "asm/macros.inc"
	.include "asm/include/wm_wmsp_request.inc"

	.text

	arm_func_start WMSP_RequestThread
WMSP_RequestThread: ; 0x027E1CC0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r0, _027E1D58 ; =_027F8878
	mov r6, #1
	ldr r8, _027E1D5C ; =wmspW
	ldr sb, [r0, #0x550]
	ldr r5, _027E1D60 ; =_027F7184
	add r7, sp, #0
	mov r4, #0
	mov fp, r6
_027E1CE4:
	mov r1, r7
	mov r2, fp
	add r0, r8, #0x88
	bl OS_ReceiveMessage
	ldr r0, [sp]
	cmp r0, #0
	bne _027E1D08
	bl OS_ExitThread
	b _027E1D50
_027E1D08:
	ldrh sl, [r0]
	tst sl, #0x8000
	bicne r0, sl, #0x8000
	movne r0, r0, lsl #0x10
	movne sl, r0, lsr #0x10
	cmp sl, #0x2e
	bhs _027E1D40
	str r6, [sb, #4]
	strh sl, [sb, #2]
	ldr r0, [sp]
	ldr r1, [r5, sl, lsl #2]
	mov lr, pc
	bx r1
_027E1D3C:
	str r4, [sb, #4]
_027E1D40:
	ldr r0, [sp]
	orr r1, sl, #0x8000
	strh r1, [r0]
	b _027E1CE4
_027E1D50:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027E1D58: .word _027F8878
_027E1D5C: .word wmspW
_027E1D60: .word _027F7184
	arm_func_end WMSP_RequestThread

	arm_func_start WmspRequestFuncDummy
WmspRequestFuncDummy: ; 0x027E1D64
	bx lr
	arm_func_end WmspRequestFuncDummy
