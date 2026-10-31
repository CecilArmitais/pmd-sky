	.include "asm/macros.inc"
	.include "asm/include/wram_frag_OS_InitReset.inc"

	.text

	arm_func_start OS_InitReset
OS_InitReset: ; 0x037FDD7C
	stmdb sp!, {r3, lr}
	ldr r2, _037FDDAC ; =_03807858
	ldrh r0, [r2]
	cmp r0, #0
	bne _037FDDA4
	ldr r1, _037FDDB0 ; =OSi_CommonCallback
	mov r3, #1
	mov r0, #0xc
	strh r3, [r2]
	bl PXI_SetFifoRecvCallback
_037FDDA4:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FDDAC: .word _03807858
_037FDDB0: .word OSi_CommonCallback
	arm_func_end OS_InitReset

	arm_func_start OS_IsResetOccurred
OS_IsResetOccurred: ; 0x037FDDB4
	ldr r0, _037FDDC0 ; =_03807858
	ldrh r0, [r0, #2]
	bx lr
	.align 2, 0
_037FDDC0: .word _03807858
	arm_func_end OS_IsResetOccurred

	arm_func_start OSi_CommonCallback
OSi_CommonCallback: ; 0x037FDDC4
	stmdb sp!, {r3, lr}
	and r0, r1, #0x7f00
	mov r0, r0, lsl #8
	mov r0, r0, lsr #0x10
	cmp r0, #0x10
	ldreq r0, _037FDDF4 ; =_03807858
	moveq r1, #1
	streqh r1, [r0, #2]
	beq _037FDDEC
	bl sub_037FDE70
_037FDDEC:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FDDF4: .word _03807858
	arm_func_end OSi_CommonCallback

	arm_func_start OS_ResetSystem
OS_ResetSystem: ; 0x037FDDF8
	stmdb sp!, {r4, r5, r6, lr}
	mov r0, #0
	bl MI_StopDma
	mov r0, #1
	bl MI_StopDma
	mov r0, #2
	bl MI_StopDma
	mov r0, #3
	bl MI_StopDma
	mov r0, #0x40000
	bl OS_SetIrqMask
	mvn r0, #0
	bl OS_ResetRequestIrqMask
	bl SND_Shutdown
	mov r6, #0xc
	mov r5, #0x1000
	mov r4, #0
_037FDE3C:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl PXI_SendWordByFifo
	cmp r0, #0
	bne _037FDE3C
	ldr r0, _037FDE6C ; =0x04000208
	mov r1, #0
	strh r1, [r0]
	bl OSi_DoBoot
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_037FDE6C: .word 0x04000208
	arm_func_end OS_ResetSystem
