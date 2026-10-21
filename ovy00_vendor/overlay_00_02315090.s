	.include "asm/macros.inc"
	.include "include/overlay_00_02315090.inc"

	.text

	arm_func_start RefStringHash
RefStringHash: ; 0x02315090
	ldr ip, _0231509C ; =StringHash
	ldr r0, [r0]
	bx ip
	.align 2, 0
_0231509C: .word StringHash
	arm_func_end RefStringHash

	arm_func_start RefStringCompare
RefStringCompare: ; 0x023150A0
	ldr ip, _023150B0 ; =strcasecmp
	ldr r0, [r0]
	ldr r1, [r1]
	bx ip
	.align 2, 0
_023150B0: .word strcasecmp
	arm_func_end RefStringCompare

	arm_func_start RefStringFree
RefStringFree: ; 0x023150B4
	ldr ip, _023150C0 ; =gsifree__cfg
	ldr r0, [r0]
	bx ip
	.align 2, 0
_023150C0: .word gsifree__cfg
	arm_func_end RefStringFree

	arm_func_start SBRefStrHash
SBRefStrHash: ; 0x023150C4
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r0, _02315118 ; =ov00_023294F4
	ldr r0, [r0, #4]
	cmp r0, #0
	bne _02315108
	ldr r0, _0231511C ; =RefStringCompare
	ldr ip, _02315120 ; =RefStringFree
	str r0, [sp]
	ldr r3, _02315124 ; =RefStringHash
	mov r0, #8
	mov r1, #0x64
	mov r2, #2
	str ip, [sp, #4]
	bl TableNew2
	ldr r1, _02315118 ; =ov00_023294F4
	str r0, [r1, #4]
_02315108:
	ldr r0, _02315118 ; =ov00_023294F4
	ldr r0, [r0, #4]
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_02315118: .word ov00_023294F4
_0231511C: .word RefStringCompare
_02315120: .word RefStringFree
_02315124: .word RefStringHash
	arm_func_end SBRefStrHash

	arm_func_start SBRefStrHashCleanup
SBRefStrHashCleanup: ; 0x02315128
	stmdb sp!, {r3, lr}
	ldr r0, _02315164 ; =ov00_023294F4
	ldr r0, [r0, #4]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl TableCount_Gsi
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02315164 ; =ov00_023294F4
	ldr r0, [r0, #4]
	bl TableFree
	ldr r0, _02315164 ; =ov00_023294F4
	mov r1, #0
	str r1, [r0, #4]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02315164: .word ov00_023294F4
	arm_func_end SBRefStrHashCleanup

