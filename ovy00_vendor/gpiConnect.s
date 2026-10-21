	.include "asm/macros.inc"
	.include "include/gpiConnect.inc"

	.text

	arm_func_start randomString
randomString: ; 0x02303298
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r8, r1
	mov sb, r0
	cmp r8, #0
	mov r7, #0
	ble _023032EC
	ldr r6, _023032F8 ; =ov00_0231B07C
	ldr r5, _023032FC ; =0x08421085
	mov r4, #0x3e
_023032BC:
	bl rand
	umull r1, r2, r0, r5
	sub r1, r0, r2
	add r2, r2, r1, lsr #1
	mov r2, r2, lsr #5
	umull r1, r2, r4, r2
	sub r2, r0, r1
	ldrsb r0, [r6, r2]
	strb r0, [sb, r7]
	add r7, r7, #1
	cmp r7, r8
	blt _023032BC
_023032EC:
	mov r0, #0
	strb r0, [sb, r7]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_023032F8: .word ov00_0231B07C
_023032FC: .word 0x08421085
	arm_func_end randomString

