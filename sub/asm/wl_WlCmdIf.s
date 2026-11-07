	.include "asm/macros.inc"
	.include "asm/include/wl_WlCmdIf.inc"

	.text

	arm_func_start CMD_ReservedReqCmd
CMD_ReservedReqCmd: ; 0x027EC67C
	mov r0, #3
	bx lr
	arm_func_end CMD_ReservedReqCmd

	arm_func_start SendMessageToWmTask
SendMessageToWmTask: ; 0x027EC684
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r6, _027EC6E0 ; =0x0380FFF4
	mov r5, #0
	ldr r0, [r6]
	mvn r4, #0
	ldr r7, [r0, #0x1f4]
	b _027EC6D0
_027EC6A0:
	ldr r0, [r0, #0x304]
	mov r1, r7
	mov r2, r5
	bl OS_SendMessage
	cmp r0, #0
	beq _027EC6D8
	ldr r0, [r6]
	mov r1, r7
	add r0, r0, #0x1f4
	bl DeleteHeapBuf
	ldr r0, [r6]
	ldr r7, [r0, #0x1f4]
_027EC6D0:
	cmp r7, r4
	bne _027EC6A0
_027EC6D8:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_027EC6E0: .word 0x0380FFF4
	arm_func_end SendMessageToWmTask

	arm_func_start InitializeCmdIf
InitializeCmdIf: ; 0x027EC6E4
	ldr r0, _027EC6FC ; =0x0380FFF4
	mov r1, #0
	ldr r0, [r0]
	add r0, r0, #0x400
	strh r1, [r0, #0x28]
	bx lr
	.align 2, 0
_027EC6FC: .word 0x0380FFF4
	arm_func_end InitializeCmdIf
