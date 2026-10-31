	.include "asm/macros.inc"
	.include "overlay_02_frag_InitWfcSettingsOverlay.inc"

	.text

	arm_func_start InitWfcSettingsOverlay
InitWfcSettingsOverlay: ; 0x02329520
	stmdb sp!, {r4, lr}
	bl DWC_CleanupInet
	bl ov00_022BDC5C
	ldr r0, _0232955C ; =0x00040020
	mov r1, #8
	bl MemAlloc
	mov r4, r0
#ifdef EUROPE
	bl GetLanguage
	ldr r1, _02329D88 ; =ov02_023503F4_EU
	mov r2, #0
	ldr r1, [r1, r0, lsl #2]
#endif
	add r0, r4, #0x1f
	bic r0, r0, #0x1f
#if defined(NORTH_AMERICA)
	mov r1, #1
	mov r2, #0
#elif defined(JAPAN)
	mov r1, #0
	mov r2, #0x10
#endif
	bl Dwc_StartUtility
	mov r0, r4
	bl MemFree
	ldmia sp!, {r4, pc}
	.align 2, 0
_0232955C: .word 0x00040020
#ifdef EUROPE
_02329D88: .word ov02_023503F4_EU
#endif
	arm_func_end InitWfcSettingsOverlay

	arm_func_start Nns_FndInitList
Nns_FndInitList: ; 0x02329560
	mov r2, #0
	str r2, [r0]
	str r2, [r0, #4]
	strh r2, [r0, #8]
	strh r1, [r0, #0xa]
	bx lr
	arm_func_end Nns_FndInitList

	arm_func_start SetFirstObject
SetFirstObject: ; 0x02329578
	ldrh r3, [r0, #0xa]
	mov r2, #0
	add ip, r1, r3
	str r2, [ip, #4]
	str r2, [r1, r3]
	str r1, [r0]
	str r1, [r0, #4]
	ldrh r1, [r0, #8]
	add r1, r1, #1
	strh r1, [r0, #8]
	bx lr
	arm_func_end SetFirstObject
