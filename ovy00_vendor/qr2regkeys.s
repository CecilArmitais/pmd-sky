	.include "asm/macros.inc"
	.include "include/qr2regkeys.inc"

	.text

	arm_func_start qr2_internal_is_master_only_key
qr2_internal_is_master_only_key: ; 0x0231443C
	stmdb sp!, {r4, lr}
	ldr r1, _02314480 ; =ov00_0231CF68
	mov r4, r0
	ldr r1, [r1, #0x7c]
	bl strcmp
	cmp r0, #0
	beq _02314470
	ldr r1, _02314480 ; =ov00_0231CF68
	mov r0, r4
	ldr r1, [r1, #0x80]
	bl strcmp
	cmp r0, #0
	bne _02314478
_02314470:
	mov r0, #1
	ldmia sp!, {r4, pc}
_02314478:
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_02314480: .word ov00_0231CF68
	arm_func_end qr2_internal_is_master_only_key
