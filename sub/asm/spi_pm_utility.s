	.include "asm/macros.inc"
	.include "asm/include/spi_pm_utility.inc"

	.text

	arm_func_start PMi_SwitchUtilityProc
PMi_SwitchUtilityProc: ; 0x03804D90
	stmdb sp!, {r3, lr}
	cmp r0, #0xf
	addls pc, pc, r0, lsl #2
	b _03804EAC
_03804DA0: ; jump table
	b _03804EAC ; case 0
	b _03804DE0 ; case 1
	b _03804DF4 ; case 2
	b _03804E08 ; case 3
	b _03804E1C ; case 4
	b _03804E28 ; case 5
	b _03804E34 ; case 6
	b _03804E40 ; case 7
	b _03804E4C ; case 8
	b _03804E58 ; case 9
	b _03804E64 ; case 10
	b _03804E70 ; case 11
	b _03804E7C ; case 12
	b _03804E88 ; case 13
	b _03804EA0 ; case 14
	b _03804E94 ; case 15
_03804DE0:
	mov r0, #1
	bl PM_SetLEDPattern
	mov r0, #1
	bl PMi_SetLED
	b _03804EAC
_03804DF4:
	mov r0, #3
	bl PM_SetLEDPattern
	mov r0, #3
	bl PMi_SetLED
	b _03804EAC
_03804E08:
	mov r0, #2
	bl PM_SetLEDPattern
	mov r0, #2
	bl PMi_SetLED
	b _03804EAC
_03804E1C:
	mov r0, #4
	bl PMi_SetControl
	b _03804EAC
_03804E28:
	mov r0, #4
	bl PMi_ResetControl
	b _03804EAC
_03804E34:
	mov r0, #8
	bl PMi_SetControl
	b _03804EAC
_03804E40:
	mov r0, #8
	bl PMi_ResetControl
	b _03804EAC
_03804E4C:
	mov r0, #0xc
	bl PMi_SetControl
	b _03804EAC
_03804E58:
	mov r0, #0xc
	bl PMi_ResetControl
	b _03804EAC
_03804E64:
	mov r0, #1
	bl PMi_SetControl
	b _03804EAC
_03804E70:
	mov r0, #1
	bl PMi_ResetControl
	b _03804EAC
_03804E7C:
	mov r0, #2
	bl PMi_ResetControl
	b _03804EAC
_03804E88:
	mov r0, #2
	bl PMi_SetControl
	b _03804EAC
_03804E94:
	mov r0, #0x40
	bl PMi_ResetControl
	b _03804EAC
_03804EA0:
	bl SND_BeginSleep
	mov r0, #0x40
	bl PMi_SetControl
_03804EAC:
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end PMi_SwitchUtilityProc

	arm_func_start PMi_SetLED
PMi_SetLED: ; 0x03804EB4
	stmdb sp!, {r4, lr}
	mov r4, r0
	cmp r4, #1
	beq _03804ED8
	cmp r4, #2
	beq _03804EF0
	cmp r4, #3
	beq _03804EE4
	b _03804F04
_03804ED8:
	mov r0, #0x10
	bl PMi_ResetControl
	b _03804F08
_03804EE4:
	mov r0, #0x30
	bl PMi_SetControl
	b _03804F08
_03804EF0:
	mov r0, #0x20
	bl PMi_ResetControl
	mov r0, #0x10
	bl PMi_SetControl
	b _03804F08
_03804F04:
	bl OS_Terminate
_03804F08:
	ldr r0, _03804F18 ; =_0380756C
	str r4, [r0]
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_03804F18: .word _0380756C
	arm_func_end PMi_SetLED
