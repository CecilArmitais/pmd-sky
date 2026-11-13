	.include "asm/macros.inc"
	.include "overlay_02_str.inc"

	.text

	arm_func_start DWCi_STRlNLen
DWCi_STRlNLen: ; 0x0234F59C
	cmp r1, #0
	mov r3, #0
	ble _0234F5C0
_0234F5A8:
	ldrb r2, [r0, r3]
	cmp r2, #0
	beq _0234F5C0
	add r3, r3, #1
	cmp r3, r1
	blt _0234F5A8
_0234F5C0:
	mov r0, r3
	bx lr
	arm_func_end DWCi_STRlNLen

	arm_func_start DWCi_STRlConvertStringAsciiToUnicode
DWCi_STRlConvertStringAsciiToUnicode: ; 0x0234F5C8
	stmdb sp!, {r3, lr}
	sub ip, r2, #1
	cmp ip, #0
	mov lr, #0
	ble _0234F5FC
_0234F5DC:
	ldrb r3, [r1, lr]
	cmp r3, #0
	beq _0234F5FC
	mov r2, lr, lsl #1
	add lr, lr, #1
	strh r3, [r0, r2]
	cmp lr, ip
	blt _0234F5DC
_0234F5FC:
	mov r1, lr, lsl #1
	mov r2, #0
	strh r2, [r0, r1]
	mov r0, lr
	ldmia sp!, {r3, pc}
	arm_func_end DWCi_STRlConvertStringAsciiToUnicode
