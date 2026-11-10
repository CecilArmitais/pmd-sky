	.include "asm/macros.inc"
	.include "overlay_02_heap.inc"

	.text

	arm_func_start Dwci_HeaplInit
Dwci_HeaplInit: ; 0x0234E704
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r1, #0
	mov r2, #0x40000
	bl MI_CpuFill8
	mov r0, r4
	mov r1, #0x40000
	mov r2, #0
	bl NNS_FndCreateExpHeapEx
	ldr r1, _0234E740 ; =ov02_0235AB88
	cmp r0, #0
	str r0, [r1]
	ldmneia sp!, {r4, pc}
	bl OS_Terminate
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234E740: .word ov02_0235AB88
	arm_func_end Dwci_HeaplInit

	arm_func_start Dwci_HeaplEnd
Dwci_HeaplEnd: ; 0x0234E744
	stmdb sp!, {r3, lr}
	ldr r0, _0234E764 ; =ov02_0235AB88
	ldr r0, [r0]
	bl NNS_FndDestroyExpHeap
	ldr r0, _0234E764 ; =ov02_0235AB88
	mov r1, #0
	str r1, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234E764: .word ov02_0235AB88
	arm_func_end Dwci_HeaplEnd

	arm_func_start Dwci_HeaplAlloc
Dwci_HeaplAlloc: ; 0x0234E768
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r0, #1
	mov r4, r1
	bl OS_DisableIrqMask
	ldr r1, _0234E7B0 ; =ov02_0235AB88
	mov r5, r0
	ldr r0, [r1]
	mov r1, r6
	mov r2, r4
	bl NNS_FndAllocFromExpHeapEx
	movs r4, r0
	bne _0234E7A0
	bl OS_Terminate
_0234E7A0:
	mov r0, r5
	bl OS_EnableIrqMask
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0234E7B0: .word ov02_0235AB88
	arm_func_end Dwci_HeaplAlloc

	arm_func_start Dwci_HeaplAllocEx
Dwci_HeaplAllocEx: ; 0x0234E7B4
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl Dwci_HeaplAlloc
	mov r2, r4
	mov r1, #0
	mov r4, r0
	bl MI_CpuFill8
	mov r0, r4
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_HeaplAllocEx

	arm_func_start Dwci_HeaplFree
Dwci_HeaplFree: ; 0x0234E7D8
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #1
	bl OS_DisableIrqMask
	ldr r1, [r5]
	mov r4, r0
	cmp r1, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, _0234E818 ; =ov02_0235AB88
	ldr r0, [r0]
	bl NNS_FndFreeToExpHeap
	mov r0, r4
	bl OS_EnableIrqMask
	mov r0, #0
	str r0, [r5]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0234E818: .word ov02_0235AB88
	arm_func_end Dwci_HeaplFree

	arm_func_start Dwci_HeaplFree2
Dwci_HeaplFree2: ; 0x0234E81C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #1
	bl OS_DisableIrqMask
	mov r4, r0
	cmp r5, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, _0234E854 ; =ov02_0235AB88
	mov r1, r5
	ldr r0, [r0]
	bl NNS_FndFreeToExpHeap
	mov r0, r4
	bl OS_EnableIrqMask
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0234E854: .word ov02_0235AB88
	arm_func_end Dwci_HeaplFree2
