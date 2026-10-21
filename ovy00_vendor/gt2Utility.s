	.include "asm/macros.inc"
	.include "include/gt2Utility.inc"

	.text

	arm_func_start gti2MessageCheck
gti2MessageCheck: ; 0x02310E00
	stmdb sp!, {r4, lr}
	ldr r2, [r0]
	mov r4, r1
	cmp r2, #0
	bne _02310E28
	ldr r2, _02310E4C ; =ov00_0231BF14
	mov r1, #0
	str r2, [r0]
	str r1, [r4]
	ldmia sp!, {r4, pc}
_02310E28:
	ldr r1, [r4]
	mvn r0, #0
	cmp r1, r0
	ldmneia sp!, {r4, pc}
	mov r0, r2
	bl strlen
	add r0, r0, #1
	str r0, [r4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_02310E4C: .word ov00_0231BF14
	arm_func_end gti2MessageCheck

