	.include "asm/macros.inc"
	.include "include/dwcauth_dwc_svl.inc"

	.text

	arm_func_start DWC_Svl_Init
DWC_Svl_Init: ; 0x022DF910
	stmdb sp!, {r3, r4, r5, lr}
	ldr r2, _022DF998 ; =ov00_02326D68
	mov r5, r0
	ldr r0, [r2]
	mov r4, r1
	cmp r0, #0
	beq _022DF940
	ldr r1, _022DF99C ; =0xFFFFA1DC
	mov r0, #9
	bl DWCi_SetError
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022DF940:
	ldr r0, _022DF9A0 ; =ov00_023192B8
	ldr r1, _022DF9A4 ; =0x00001C20
	blx r5
	ldr r1, _022DF998 ; =ov00_02326D68
	cmp r0, #0
	str r0, [r1]
	bne _022DF970
	ldr r1, _022DF99C ; =0xFFFFA1DC
	mov r0, #9
	bl DWCi_SetError
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022DF970:
	ldr r2, _022DF9A4 ; =0x00001C20
	mov r1, #0
	bl MI_CpuFill8
	ldr r1, _022DF998 ; =ov00_02326D68
	mov r0, #1
	ldr r2, [r1]
	str r5, [r2]
	ldr r1, [r1]
	str r4, [r1, #4]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DF998: .word ov00_02326D68
_022DF99C: .word 0xFFFFA1DC
_022DF9A0: .word ov00_023192B8
_022DF9A4: .word 0x00001C20
	arm_func_end DWC_Svl_Init

	arm_func_start DWC_Svl_Cleanup
DWC_Svl_Cleanup: ; 0x022DF9A8
	stmdb sp!, {r3, lr}
	ldr r0, _022DF9EC ; =ov00_02326D68
	ldr r0, [r0]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	add r0, r0, #8
	bl DWC_Http_Destroy
	ldr r1, _022DF9EC ; =ov00_02326D68
	ldr r0, _022DF9F0 ; =ov00_023192C8
	ldr r1, [r1]
	mov r2, #0
	ldr r3, [r1, #4]
	blx r3
	ldr r0, _022DF9EC ; =ov00_02326D68
	mov r1, #0
	str r1, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DF9EC: .word ov00_02326D68
_022DF9F0: .word ov00_023192C8
	arm_func_end DWC_Svl_Cleanup

	arm_func_start DWC_Svl_GetTokenAsync
DWC_Svl_GetTokenAsync: ; 0x022DF9F4
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0xb0
	ldr r2, _022DFC38 ; =ov00_02326D68
	mov r5, r0
	ldr r2, [r2]
	mov r0, r1
	add r2, r2, #0x1000
	str r1, [r2, #0xc1c]
	mov r1, #0
	mov r2, #0x174
	bl MI_CpuFill8
	ldr r0, _022DFC38 ; =ov00_02326D68
	ldr r1, [r0]
	add r0, r1, #0x1000
	ldr r0, [r0, #0xbac]
	cmp r0, #0
	beq _022DFA4C
	add r0, r1, #0x1b40
	bl OS_IsThreadTerminated
	cmp r0, #0
	bne _022DFA4C
	bl OS_Terminate
_022DFA4C:
	ldr r0, _022DFC3C ; =ov00_02318BC8
	ldr r1, _022DFC38 ; =ov00_02326D68
	ldr r0, [r0]
	mov r3, #0
	ldr r4, [r1]
	mov r2, #0x1000
	str r0, [sp]
	str r3, [sp, #4]
	str r2, [sp, #8]
	ldr r2, [r4]
	ldr r1, _022DFC40 ; =ov00_023192D8
	str r2, [sp, #0xc]
	ldr r2, [r4, #4]
	str r2, [sp, #0x10]
	bl strcmp
	cmp r0, #0
	movne r0, #1
	strne r0, [sp, #0x14]
	moveq r0, #0
	ldr r2, _022DFC44 ; =0x00004E20
	streq r0, [sp, #0x14]
	add r1, sp, #0
	add r0, r4, #8
	str r2, [sp, #0x18]
	bl DWC_Http_Create
	cmp r0, #0
	beq _022DFAD0
	ldr r1, _022DFC48 ; =0xFFFFA1DC
	mov r0, #9
	bl DWCi_SetError
	add sp, sp, #0xb0
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022DFAD0:
	add r0, sp, #0x1c
	bl DWC_Auth_GetCalInfoFromNVRAM
	cmp r0, #0
	beq _022DFB00
	ldr r0, _022DFC38 ; =ov00_02326D68
	add r1, sp, #0x1c
	ldr r0, [r0]
	mov r2, #0
	add r0, r0, #8
	bl DWC_Auth_SetCalInfoToHttp
	cmp r0, #0
	bne _022DFB28
_022DFB00:
	ldr r0, _022DFC38 ; =ov00_02326D68
	ldr r0, [r0]
	add r0, r0, #8
	bl DWC_Http_Destroy
	ldr r1, _022DFC48 ; =0xFFFFA1DC
	mov r0, #9
	bl DWCi_SetError
	add sp, sp, #0xb0
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022DFB28:
	ldr r0, _022DFC38 ; =ov00_02326D68
	ldr r1, _022DFC4C ; =ov00_023192F8
	ldr r0, [r0]
	ldr r2, _022DFC50 ; =ov00_02319300
	add r0, r0, #8
	mov r3, #6
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	bne _022DFB70
	ldr r0, _022DFC38 ; =ov00_02326D68
	ldr r1, _022DFC54 ; =ov00_02319308
	ldr r0, [r0]
	mov r2, r5
	add r0, r0, #8
	mov r3, #4
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	beq _022DFB98
_022DFB70:
	ldr r0, _022DFC38 ; =ov00_02326D68
	ldr r0, [r0]
	add r0, r0, #8
	bl DWC_Http_Destroy
	ldr r1, _022DFC48 ; =0xFFFFA1DC
	mov r0, #9
	bl DWCi_SetError
	add sp, sp, #0xb0
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022DFB98:
	ldr r0, _022DFC38 ; =ov00_02326D68
	ldr r0, [r0]
	add r0, r0, #8
	bl DWC_Http_FinishHeader
	cmp r0, #0
	beq _022DFBD8
	ldr r0, _022DFC38 ; =ov00_02326D68
	ldr r0, [r0]
	add r0, r0, #8
	bl DWC_Http_Destroy
	ldr r1, _022DFC48 ; =0xFFFFA1DC
	mov r0, #9
	bl DWCi_SetError
	add sp, sp, #0xb0
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022DFBD8:
	ldr r0, _022DFC58 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	bl OS_GetThreadPriority
	ldr r1, _022DFC38 ; =ov00_02326D68
	ldr r2, [r1]
	sub r1, r0, #1
	add r0, r2, #8
	bl DWC_Http_StartThread
	ldr r0, _022DFC38 ; =ov00_02326D68
	ldr r1, [r0]
	add r0, r1, #0x1000
	ldr r0, [r0, #0xbac]
	cmp r0, #0
	addne sp, sp, #0xb0
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, pc}
	add r0, r1, #8
	bl DWC_Http_Destroy
	ldr r1, _022DFC48 ; =0xFFFFA1DC
	mov r0, #9
	bl DWCi_SetError
	mov r0, #0
	add sp, sp, #0xb0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DFC38: .word ov00_02326D68
_022DFC3C: .word ov00_02318BC8
_022DFC40: .word ov00_023192D8
_022DFC44: .word 0x00004E20
_022DFC48: .word 0xFFFFA1DC
_022DFC4C: .word ov00_023192F8
_022DFC50: .word ov00_02319300
_022DFC54: .word ov00_02319308
_022DFC58: .word OSi_ThreadInfo
	arm_func_end DWC_Svl_GetTokenAsync

	arm_func_start DWC_Svl_Process
DWC_Svl_Process: ; 0x022DFC5C
	stmdb sp!, {r3, lr}
	ldr r0, _022DFD28 ; =ov00_02326D68
	ldr r1, [r0]
	cmp r1, #0
	moveq r0, #0
	ldmeqia sp!, {r3, pc}
	add r0, r1, #0x1000
	ldr r0, [r0, #0xbac]
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	add r0, r1, #0x1b40
	bl OS_IsThreadTerminated
	cmp r0, #1
	bne _022DFD20
	ldr r0, _022DFD28 ; =ov00_02326D68
	ldr r1, [r0]
	add r0, r1, #0x1000
	ldr r0, [r0, #0x28]
	cmp r0, #7
	beq _022DFCF4
	cmp r0, #8
	bne _022DFD04
	bl DWCi_Svl_ParseHttp
	cmp r0, #0
	bne _022DFCDC
	ldr r0, _022DFD28 ; =ov00_02326D68
	ldr r0, [r0]
	add r0, r0, #8
	bl DWC_Http_Destroy
	mov r0, #4
	ldmia sp!, {r3, pc}
_022DFCDC:
	ldr r0, _022DFD28 ; =ov00_02326D68
	ldr r0, [r0]
	add r0, r0, #8
	bl DWC_Http_Destroy
	mov r0, #3
	ldmia sp!, {r3, pc}
_022DFCF4:
	add r0, r1, #8
	bl DWC_Http_Destroy
	mov r0, #5
	ldmia sp!, {r3, pc}
_022DFD04:
	add r0, r1, #8
	bl DWC_Http_Destroy
	ldr r1, _022DFD2C ; =0xFFFFA1DB
	mov r0, #0x11
	bl DWCi_SetError
	mov r0, #4
	ldmia sp!, {r3, pc}
_022DFD20:
	mov r0, #2
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DFD28: .word ov00_02326D68
_022DFD2C: .word 0xFFFFA1DB
	arm_func_end DWC_Svl_Process

	arm_func_start DWCi_Svl_ParseHttp
DWCi_Svl_ParseHttp: ; 0x022DFD30
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r0, _022DFF20 ; =ov00_02326D68
	mov r1, #0
	ldr r4, [r0]
	add r0, r4, #8
	bl DWC_Http_ParseResult
	cmp r0, #0
	bne _022DFD6C
	ldr r1, _022DFF24 ; =0xFFFF9DF3
	mov r0, #0x10
	bl DWCi_SetError
	add sp, sp, #4
	mov r0, #0
	ldmia sp!, {r3, r4, pc}
_022DFD6C:
	ldr r1, _022DFF28 ; =ov00_0231930C
	add r0, r4, #8
	bl DWC_Http_GetResult
	cmp r0, #0
	beq _022DFD84
	bl DWC_Auth_SetNasTimeDiff
_022DFD84:
	ldr r1, _022DFF2C ; =ov00_02319314
	add r0, r4, #8
	bl DWC_Http_GetResult
	cmp r0, #0
	bne _022DFDB0
	ldr r1, _022DFF24 ; =0xFFFF9DF3
	mov r0, #0x10
	bl DWCi_SetError
	add sp, sp, #4
	mov r0, #0
	ldmia sp!, {r3, r4, pc}
_022DFDB0:
	bl atoi
	ldr r1, _022DFF30 ; =_022BCA70
	mov r2, r0
	ldr r0, [r1]
	cmp r0, #0x22
	bne _022DFDE0
	ldr r1, _022DFF24 ; =0xFFFF9DF3
	mov r0, #0x10
	bl DWCi_SetError
	add sp, sp, #4
	mov r0, #0
	ldmia sp!, {r3, r4, pc}
_022DFDE0:
	cmp r2, #0xc8
	beq _022DFE04
	ldr r1, _022DFF34 ; =0xFFFF9E58
	mov r0, #0x10
	sub r1, r1, r2
	bl DWCi_SetError
	add sp, sp, #4
	mov r0, #0
	ldmia sp!, {r3, r4, pc}
_022DFE04:
	ldr r1, _022DFF38 ; =ov00_02319320
	add r2, sp, #0
	add r0, r4, #8
	mov r3, #4
	bl DWC_Http_GetBase64DecodedResult
	cmp r0, #0
	bgt _022DFE38
	ldr r1, _022DFF24 ; =0xFFFF9DF3
	mov r0, #0x10
	bl DWCi_SetError
	add sp, sp, #4
	mov r0, #0
	ldmia sp!, {r3, r4, pc}
_022DFE38:
	add r0, sp, #0
	bl atoi
	ldr r1, _022DFF30 ; =_022BCA70
	mov r2, r0
	ldr r0, [r1]
	cmp r0, #0x22
	bne _022DFE6C
	ldr r1, _022DFF24 ; =0xFFFF9DF3
	mov r0, #0x10
	bl DWCi_SetError
	add sp, sp, #4
	mov r0, #0
	ldmia sp!, {r3, r4, pc}
_022DFE6C:
	cmp r2, #0x64
	blt _022DFE90
	ldr r1, _022DFF3C ; =0xFFFFA240
	mov r0, #0x10
	sub r1, r1, r2
	bl DWCi_SetError
	add sp, sp, #4
	mov r0, #0
	ldmia sp!, {r3, r4, pc}
_022DFE90:
	ldr r0, _022DFF20 ; =ov00_02326D68
	ldr r1, _022DFF40 ; =ov00_0231932C
	ldr r2, [r0]
	add r0, r4, #8
	add r2, r2, #0x1000
	ldr r2, [r2, #0xc1c]
	mov r3, #0x40
	add r2, r2, #4
	bl DWC_Http_GetBase64DecodedResult
	ldr r0, _022DFF20 ; =ov00_02326D68
	ldr r1, _022DFF44 ; =ov00_02319334
	ldr r2, [r0]
	add r0, r4, #8
	add r2, r2, #0x1000
	ldr r2, [r2, #0xc1c]
	mov r3, #0x12c
	add r2, r2, #0x45
	bl DWC_Http_GetBase64DecodedResult
	ldr r1, _022DFF48 ; =ov00_02319344
	add r2, sp, #0
	add r0, r4, #8
	mov r3, #1
	bl DWC_Http_GetBase64DecodedResult
	ldrsb r0, [sp]
	cmp r0, #0x59
	ldreq r0, _022DFF20 ; =ov00_02326D68
	moveq r1, #1
	ldrne r0, _022DFF20 ; =ov00_02326D68
	movne r1, #0
	ldr r0, [r0]
	add r0, r0, #0x1000
	ldr r0, [r0, #0xc1c]
	str r1, [r0]
	mov r0, #1
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022DFF20: .word ov00_02326D68
_022DFF24: .word 0xFFFF9DF3
_022DFF28: .word ov00_0231930C
_022DFF2C: .word ov00_02319314
_022DFF30: .word _022BCA70
_022DFF34: .word 0xFFFF9E58
_022DFF38: .word ov00_02319320
_022DFF3C: .word 0xFFFFA240
_022DFF40: .word ov00_0231932C
_022DFF44: .word ov00_02319334
_022DFF48: .word ov00_02319344
	arm_func_end DWCi_Svl_ParseHttp

