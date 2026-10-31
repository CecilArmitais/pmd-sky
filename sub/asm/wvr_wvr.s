	.include "asm/macros.inc"
	.include "asm/include/wvr_wvr.inc"

	.text

	arm_func_start WVR_Begin
WVR_Begin: ; 0x03805248
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r3, _03805284 ; =_03809E88
	mov r1, #0
	ldr r0, _03805288 ; =_03809E98
	mov r2, #0xa4
	stmib r3, {r1, r4}
	bl MI_CpuFill8
	mov r0, r4
	bl WvrBegin
	ldr r0, _03805284 ; =_03809E88
	mov r1, #3
	strb r1, [r0]
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_03805284: .word _03809E88
_03805288: .word _03809E98
	arm_func_end WVR_Begin

	arm_func_start WVR_Shutdown
WVR_Shutdown: ; 0x0380528C
	stmdb sp!, {r3, lr}
	ldr r2, _038052B8 ; =0x04000304
	mov r0, #1
	ldrh r1, [r2]
	bic r1, r1, #2
	strh r1, [r2]
	bl PM_SetLEDPattern
	mov r0, #1
	bl PMi_SetLED
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_038052B8: .word 0x04000304
	arm_func_end WVR_Shutdown

	arm_func_start WvrBegin
WvrBegin: ; 0x038052BC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0x50
	str r0, [sp, #0x44]
	ldr r0, _03805354 ; =_0380AAFC
	mov sb, #4
	mov r7, #8
	mov r4, #3
	ldr r1, _03805358 ; =_0380AAFC
	ldr r6, _0380535C ; =_03809F3C
	mov sl, #0x600
	mov r8, #0
	mov r5, #0x1c0
	mov lr, #0x40
	mov ip, #5
	mov r3, #7
	mov r2, #9
	str r0, [sp, #0x1c]
	str r1, [sp, #0x20]
	add r0, sp, #0x1c
	add r1, sp, #0
	str sl, [sp, #0x24]
	str sb, [sp, #0x28]
	str r8, [sp, #0x3c]
	str r7, [sp, #0x40]
	str r6, [sp, #0x48]
	str r5, [sp, #0x4c]
	str r4, [sp]
	str lr, [sp, #0x38]
	str r4, [sp, #8]
	str sb, [sp, #0x18]
	str ip, [sp, #0x10]
	str r3, [sp, #4]
	str r7, [sp, #0x14]
	str r2, [sp, #0xc]
	bl WM_sp_init
	add sp, sp, #0x50
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	bx lr
	.align 2, 0
_03805354: .word _0380AAFC
_03805358: .word _0380AAFC
_0380535C: .word _03809F3C
	arm_func_end WvrBegin
