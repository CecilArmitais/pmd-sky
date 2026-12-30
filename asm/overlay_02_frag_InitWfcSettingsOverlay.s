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
	bl DWC_StartUtility
	mov r0, r4
	bl MemFree
	ldmia sp!, {r4, pc}
	.align 2, 0
_0232955C: .word 0x00040020
#ifdef EUROPE
_02329D88: .word ov02_023503F4_EU
#endif
	arm_func_end InitWfcSettingsOverlay

	.rodata

#ifdef EUROPE
	.global ov02_023503F4_EU
ov02_023503F4_EU:
	.byte 0x01, 0x00, 0x00, 0x00, 0x02, 0x00, 0x00, 0x00, 0x03, 0x00, 0x00, 0x00, 0x04, 0x00, 0x00, 0x00
	.byte 0x05, 0x00, 0x00, 0x00
#endif
