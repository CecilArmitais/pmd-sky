	.include "asm/macros.inc"
	.include "include/overlay_00_022DB054.inc"

	.text

	arm_func_start Dwc_Init
Dwc_Init: ; 0x022DB054
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r0, _022DB0CC ; =_02000C34
	mov r5, #0
	bl OSi_ReferSymbol
	mov r0, r6
	bl DWC_BM_Init
	mov r4, r0
	bl DWC_Auth_CheckWiFiIDNeedCreate
	cmp r0, #0
	beq _022DB08C
	mov r0, r6
	bl DWCi_AUTH_MakeWiFiID
	mov r5, #1
_022DB08C:
	cmp r4, #0
	bge _022DB0A4
	cmp r5, #0
	movne r4, #2
	moveq r4, #3
	b _022DB0B0
_022DB0A4:
	cmp r5, #0
	movne r4, #1
	moveq r4, #0
_022DB0B0:
	ldr r0, _022DB0D0 ; =DWCi_GsMalloc
	ldr r1, _022DB0D4 ; =DWCi_GsFree
	ldr r2, _022DB0D8 ; =DWCi_GsRealloc
	ldr r3, _022DB0DC ; =DWCi_GsMemalign
	bl GsiMemoryCallbacksSet
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022DB0CC: .word _02000C34
_022DB0D0: .word DWCi_GsMalloc
_022DB0D4: .word DWCi_GsFree
_022DB0D8: .word DWCi_GsRealloc
_022DB0DC: .word DWCi_GsMemalign
	arm_func_end Dwc_Init
