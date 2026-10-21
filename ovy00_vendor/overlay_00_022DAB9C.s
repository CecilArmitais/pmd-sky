	.include "asm/macros.inc"
	.include "include/overlay_00_022DAB9C.inc"

	.text

	arm_func_start Dwc_AC_StartupGetWdsInfo
Dwc_AC_StartupGetWdsInfo: ; 0x022DAB9C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl Wds_GetWorkAreaSize
	mov r1, r0
	mov r0, #1
	bl DWC_Alloc
	ldr r2, _022DAC04 ; =ov00_02326CA8
	ldr r1, _022DAC08 ; =0x00000794
	str r0, [r2, #4]
	mov r0, #1
	bl DWC_Alloc
	ldr r2, _022DAC04 ; =ov00_02326CA8
	mov r1, #0
	str r0, [r2]
	ldr r2, _022DAC08 ; =0x00000794
	bl MI_CpuFill8
	ldr r1, _022DAC04 ; =ov00_02326CA8
	mov r2, #0
	ldr r3, [r1]
	mov r0, #1
	str r5, [r3]
	ldr r3, [r1]
	str r4, [r3, #0x790]
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DAC04: .word ov00_02326CA8
_022DAC08: .word 0x00000794
	arm_func_end Dwc_AC_StartupGetWdsInfo

	arm_func_start Dwc_AC_ProcessGetWdsInfo
Dwc_AC_ProcessGetWdsInfo: ; 0x022DAC0C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r1, _022DAF24 ; =ov00_02326CA8
	ldr r0, [r1, #4]
	cmp r0, #0
	ldrne r3, [r1]
	cmpne r3, #0
	moveq r0, #3
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r2, [r1, #8]
	mov r6, #1
	cmp r2, #0xb
	addls pc, pc, r2, lsl #2
	b _022DAF1C
_022DAC40: ; jump table
	b _022DAC70 ; case 0
	b _022DAF1C ; case 1
	b _022DAC9C ; case 2
	b _022DAF1C ; case 3
	b _022DACF4 ; case 4
	b _022DAD58 ; case 5
	b _022DAF1C ; case 6
	b _022DAD80 ; case 7
	b _022DAF1C ; case 8
	b _022DAE54 ; case 9
	b _022DAEF0 ; case 10
	b _022DAF18 ; case 11
_022DAC70:
	str r6, [r1, #8]
	ldr r3, [r3, #0x790]
	ldr r1, _022DAF28 ; =WDS_Initialize_CB
	mov r2, #0
	bl Wds_Initialize
	cmp r0, #0
	beq _022DAF1C
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #0xb
	str r1, [r0, #8]
	b _022DAF1C
_022DAC9C:
	ldr r0, _022DAF2C ; =WDS_StartScan_CB
	mov r2, #3
	str r2, [r1, #8]
	bl WDS_StartScan
	cmp r0, #0
	bne _022DACE4
	ldr r0, _022DAF24 ; =ov00_02326CA8
	ldr r1, [r0]
	ldr r0, [r1, #8]
	ldr r1, [r1, #4]
	cmp r0, #0
	cmpeq r1, #0
	bne _022DAF1C
	bl OS_GetTick
	ldr r2, _022DAF24 ; =ov00_02326CA8
	ldr r2, [r2]
	stmib r2, {r0, r1}
	b _022DAF1C
_022DACE4:
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #0xa
	str r1, [r0, #8]
	b _022DAF1C
_022DACF4:
	bl OS_GetTick
	ldr r3, _022DAF24 ; =ov00_02326CA8
	ldr r2, _022DAF30 ; =0x000082EA
	ldr r4, [r3]
	mov r3, #0
	ldr r5, [r4, #4]
	ldr r4, [r4, #8]
	subs r5, r0, r5
	sbc r0, r1, r4
	mov r1, r0, lsl #6
	orr r1, r1, r5, lsr #26
	mov r0, r5, lsl #6
	bl _ll_udiv
	ldr r2, _022DAF34 ; =0x00000BB8
	cmp r1, #0
	cmpeq r0, r2
	bhs _022DAD48
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #2
	str r1, [r0, #8]
	b _022DAF1C
_022DAD48:
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #5
	str r1, [r0, #8]
	b _022DAF1C
_022DAD58:
	ldr r0, _022DAF38 ; =WDS_EndScan_CB
	mov r2, #6
	str r2, [r1, #8]
	bl WDS_EndScan
	cmp r0, #0
	beq _022DAF1C
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #0xa
	str r1, [r0, #8]
	b _022DAF1C
_022DAD80:
	add r0, r3, #0xc
	bl WDS_GetApInfoAll
	cmp r0, #0
	mov r4, #0
	ldrne r0, _022DAF24 ; =ov00_02326CA8
	movne r1, #0xa
	strne r1, [r0, #8]
	ldr r8, _022DAF24 ; =ov00_02326CA8
	sub r1, r4, #1
	ldr r0, [r8]
	mov r5, r4
	mov r7, r4
	str r1, [r0, #0x78c]
_022DADB4:
	ldr r2, [r8]
	add r1, r2, r7
	ldr r0, [r1, #0xc]
	cmp r0, #0
	beq _022DAE18
	ldrb r0, [r1, #0x78]
	tst r0, #2
	beq _022DAE18
	ldrb r0, [r1, #0x77]
	cmp r0, #3
	bhi _022DAE18
	add r0, r2, #0x32
	add r0, r0, r7
	bl IsValidApnum
	cmp r0, #0
	beq _022DAE18
	ldr r1, [r8]
	add r0, r1, r7
	ldrh r0, [r0, #0x10]
	cmp r0, r5
	blo _022DAE18
	str r4, [r1, #0x78c]
	ldr r0, [r8]
	add r0, r0, r7
	ldrh r5, [r0, #0x10]
_022DAE18:
	add r4, r4, #1
	cmp r4, #0x10
	add r7, r7, #0x78
	blt _022DADB4
	ldr r1, _022DAF24 ; =ov00_02326CA8
	mov r2, #8
	ldr r0, _022DAF3C ; =WDS_End_CB
	str r2, [r1, #8]
	bl WDS_End
	cmp r0, #0
	beq _022DAF1C
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #0xb
	str r1, [r0, #8]
	b _022DAF1C
_022DAE54:
	ldr r2, [r3, #0x78c]
	cmp r2, #0
	movlt r0, #0xb
	strlt r0, [r1, #8]
	blt _022DAF1C
	add r1, r3, #0x12
	mov r0, #0x78
	mla r0, r2, r0, r1
	ldr r1, [r3]
	mov r2, #0x20
	bl MI_CpuCopy8
	ldr r1, _022DAF24 ; =ov00_02326CA8
	mov r0, #0x78
	ldr r4, [r1]
	mov r2, #0x20
	ldr r1, [r4]
	ldr r3, [r4, #0x78c]
	add r4, r4, #0x56
	mla r0, r3, r0, r4
	add r1, r1, #0x20
	bl MI_CpuCopy8
	ldr r1, _022DAF24 ; =ov00_02326CA8
	mov r0, #0x78
	ldr r4, [r1]
	mov r2, #0xa
	ldr r5, [r4, #0x78c]
	ldr r3, [r4]
	mla r4, r5, r0, r4
	ldrb r4, [r4, #0x77]
	str r4, [r3, #0x40]
	ldr r4, [r1]
	ldr r1, [r4]
	ldr r3, [r4, #0x78c]
	add r4, r4, #0x32
	mla r0, r3, r0, r4
	add r1, r1, #0x44
	bl MI_CpuCopy8
	mov r6, #2
	b _022DAF1C
_022DAEF0:
	ldr r0, _022DAF40 ; =WDS_Error_End_CB
	mov r2, #8
	str r2, [r1, #8]
	bl WDS_End
	cmp r0, #0
	beq _022DAF1C
	ldr r0, _022DAF24 ; =ov00_02326CA8
	mov r1, #0xb
	str r1, [r0, #8]
	b _022DAF1C
_022DAF18:
	mov r6, #3
_022DAF1C:
	mov r0, r6
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022DAF24: .word ov00_02326CA8
_022DAF28: .word WDS_Initialize_CB
_022DAF2C: .word WDS_StartScan_CB
_022DAF30: .word 0x000082EA
_022DAF34: .word 0x00000BB8
_022DAF38: .word WDS_EndScan_CB
_022DAF3C: .word WDS_End_CB
_022DAF40: .word WDS_Error_End_CB
	arm_func_end Dwc_AC_ProcessGetWdsInfo

	arm_func_start Dwc_AC_CancelGetWdsInfo
Dwc_AC_CancelGetWdsInfo: ; 0x022DAF44
	ldr r0, _022DAF5C ; =ov00_02326CA8
	ldr r1, [r0, #8]
	cmp r1, #4
	moveq r1, #5
	streq r1, [r0, #8]
	bx lr
	.align 2, 0
_022DAF5C: .word ov00_02326CA8
	arm_func_end Dwc_AC_CancelGetWdsInfo

	arm_func_start DWC_AC_CleanupGetWDSInfo
DWC_AC_CleanupGetWDSInfo: ; 0x022DAF60
	stmdb sp!, {r3, lr}
	ldr r0, _022DAFB8 ; =ov00_02326CA8
	ldr r1, [r0, #4]
	cmp r1, #0
	beq _022DAF8C
	mov r0, #1
	mov r2, #0
	bl DWC_Free
	ldr r0, _022DAFB8 ; =ov00_02326CA8
	mov r1, #0
	str r1, [r0, #4]
_022DAF8C:
	ldr r0, _022DAFB8 ; =ov00_02326CA8
	ldr r1, [r0]
	cmp r1, #0
	ldmeqia sp!, {r3, pc}
	mov r0, #1
	mov r2, #0
	bl DWC_Free
	ldr r0, _022DAFB8 ; =ov00_02326CA8
	mov r1, #0
	str r1, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DAFB8: .word ov00_02326CA8
	arm_func_end DWC_AC_CleanupGetWDSInfo

	arm_func_start IsValidApnum
IsValidApnum: ; 0x022DAFBC
	mov r2, #0
_022DAFC0:
	ldrb r1, [r0, r2]
	cmp r1, #0x20
	blo _022DAFD4
	cmp r1, #0x7e
	bls _022DAFDC
_022DAFD4:
	mov r0, #0
	bx lr
_022DAFDC:
	add r2, r2, #1
	cmp r2, #0xa
	blt _022DAFC0
	mov r0, #1
	bx lr
	arm_func_end IsValidApnum

	arm_func_start WDS_Initialize_CB
WDS_Initialize_CB: ; 0x022DAFF0
	ldr r0, _022DB000 ; =ov00_02326CA8
	mov r1, #2
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022DB000: .word ov00_02326CA8
	arm_func_end WDS_Initialize_CB

	arm_func_start WDS_StartScan_CB
WDS_StartScan_CB: ; 0x022DB004
	ldr r0, _022DB014 ; =ov00_02326CA8
	mov r1, #4
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022DB014: .word ov00_02326CA8
	arm_func_end WDS_StartScan_CB

	arm_func_start WDS_EndScan_CB
WDS_EndScan_CB: ; 0x022DB018
	ldr r0, _022DB028 ; =ov00_02326CA8
	mov r1, #7
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022DB028: .word ov00_02326CA8
	arm_func_end WDS_EndScan_CB

	arm_func_start WDS_End_CB
WDS_End_CB: ; 0x022DB02C
	ldr r0, _022DB03C ; =ov00_02326CA8
	mov r1, #9
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022DB03C: .word ov00_02326CA8
	arm_func_end WDS_End_CB

	arm_func_start WDS_Error_End_CB
WDS_Error_End_CB: ; 0x022DB040
	ldr r0, _022DB050 ; =ov00_02326CA8
	mov r1, #0xb
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022DB050: .word ov00_02326CA8
	arm_func_end WDS_Error_End_CB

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
