	.include "asm/macros.inc"
	.include "include/dwcauth_dwc_auth.inc"

	.text

	arm_func_start DWC_Auth_SetCustomNas
DWC_Auth_SetCustomNas: ; 0x022DBC84
	ldr r1, _022DBC90 ; =ov00_02318BC8
	str r0, [r1]
	bx lr
	.align 2, 0
_022DBC90: .word ov00_02318BC8
	arm_func_end DWC_Auth_SetCustomNas

	arm_func_start Dwc_Auth_GetCustomNas
Dwc_Auth_GetCustomNas: ; 0x022DBC94
	ldr r0, _022DBCA0 ; =ov00_02318BC8
	ldr r0, [r0]
	bx lr
	.align 2, 0
_022DBCA0: .word ov00_02318BC8
	arm_func_end Dwc_Auth_GetCustomNas

	arm_func_start DWC_Auth_Create
DWC_Auth_Create: ; 0x022DBCA4
	stmdb sp!, {r3, r4, r5, lr}
	ldr r2, _022DBDB8 ; =DWCauthingamesncheckresult
	mov r5, r0
	ldr r0, [r2, #8]
	mov r4, r1
	cmp r0, #0
	ldr r2, [r5, #0x40]
	movne r0, #2
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r0, _022DBDBC ; =ov00_02318C0C
	ldr r1, _022DBDC0 ; =0x000013F4
	blx r2
	ldr r1, _022DBDB8 ; =DWCauthingamesncheckresult
	cmp r0, #0
	str r0, [r1, #8]
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r2, _022DBDC0 ; =0x000013F4
	mov r1, #0
	bl MI_CpuFill8
	ldr r3, _022DBDB8 ; =DWCauthingamesncheckresult
	mov r1, #0
	ldr r0, [r3, #8]
	mov r2, #0x1c4
	add r0, r0, #0x1000
	str r4, [r0, #0x314]
	str r1, [r3]
	ldr r0, [r3, #8]
	add r0, r0, #8
	add r0, r0, #0x1000
	bl MI_CpuFill8
	ldr r1, _022DBDB8 ; =DWCauthingamesncheckresult
	ldr r2, _022DBDC4 ; =0x00004E84
	ldr r0, [r1, #8]
	mov r4, #4
	add r0, r0, #0x1000
	str r2, [r0, #8]
	ldr lr, [r1, #8]
	add r0, lr, #0x1cc
	add ip, r0, #0x1000
_022DBD44:
	ldmia r5!, {r0, r1, r2, r3}
	stmia ip!, {r0, r1, r2, r3}
	subs r4, r4, #1
	bne _022DBD44
	ldmia r5, {r0, r1}
	stmia ip, {r0, r1}
	add r0, lr, #0x1100
	mov r2, #0
	strh r2, [r0, #0xfe]
	ldr r1, _022DBDB8 ; =DWCauthingamesncheckresult
	mov r0, #1
	ldr r1, [r1, #8]
	add r1, r1, #0x1000
	strb r2, [r1, #0x20b]
	bl DWCi_Auth_Start
	ldr r2, _022DBDB8 ; =DWCauthingamesncheckresult
	ldr r1, [r2, #8]
	add r1, r1, #0x1000
	str r0, [r1, #4]
	ldr r0, [r2, #8]
	add r0, r0, #0x1000
	ldr r0, [r0, #4]
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, #0
	str r0, [r2, #4]
	bl DWCi_Auth_StartThread
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DBDB8: .word DWCauthingamesncheckresult
_022DBDBC: .word ov00_02318C0C
_022DBDC0: .word 0x000013F4
_022DBDC4: .word 0x00004E84
	arm_func_end DWC_Auth_Create

	arm_func_start DWCi_Auth_StartThread
DWCi_Auth_StartThread: ; 0x022DBDC8
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r0, _022DBE70 ; =DWCauthingamesncheckresult
	ldr r0, [r0, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_InitMutex
	ldr r1, _022DBE70 ; =DWCauthingamesncheckresult
	mov r2, #0
	ldr r0, [r1, #8]
	add r0, r0, #0x1000
	str r2, [r0, #0x3f0]
	ldr r1, [r1, #8]
	add r0, r1, #0x1000
	ldr r0, [r0, #0x384]
	cmp r0, #0
	beq _022DBE24
	add r0, r1, #0x318
	add r0, r0, #0x1000
	bl OS_IsThreadTerminated
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, pc}
_022DBE24:
	ldr r0, _022DBE70 ; =DWCauthingamesncheckresult
	mov r3, #0x1000
	ldr lr, [r0, #8]
	ldr r1, _022DBE74 ; =DWCi_Auth_Thread
	add r0, lr, #0x318
	ldr r2, _022DBE78 ; =ov00_02326CBC
	str r3, [sp]
	mov ip, #0x10
	add r0, r0, #0x1000
	add r3, lr, #0x1000
	str ip, [sp, #4]
	bl OS_CreateThread
	ldr r0, _022DBE70 ; =DWCauthingamesncheckresult
	ldr r0, [r0, #8]
	add r0, r0, #0x318
	add r0, r0, #0x1000
	bl OS_WakeupThreadDirect
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DBE70: .word DWCauthingamesncheckresult
_022DBE74: .word DWCi_Auth_Thread
_022DBE78: .word ov00_02326CBC
	arm_func_end DWCi_Auth_StartThread

	arm_func_start DWC_Auth_Abort
DWC_Auth_Abort: ; 0x022DBE7C
	stmdb sp!, {r3, lr}
	ldr r0, _022DBF04 ; =DWCauthingamesncheckresult
	ldr r0, [r0, #8]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_LockMutex
	ldr r1, _022DBF04 ; =DWCauthingamesncheckresult
	mov r2, #1
	ldr r0, [r1, #8]
	add r0, r0, #0x1000
	str r2, [r0, #0x3f0]
	ldr r0, [r1, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_UnlockMutex
	ldr r0, _022DBF04 ; =DWCauthingamesncheckresult
	ldr r0, [r0, #8]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x314]
	cmp r0, #0
	beq _022DBEDC
	bl DWC_Http_Abort
_022DBEDC:
	ldr r0, _022DBF04 ; =DWCauthingamesncheckresult
	ldr r1, [r0, #8]
	add r0, r1, #0x1000
	ldr r0, [r0, #0x384]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	add r0, r1, #0x318
	add r0, r0, #0x1000
	bl OS_JoinThread
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DBF04: .word DWCauthingamesncheckresult
	arm_func_end DWC_Auth_Abort

	arm_func_start DWC_Auth_Destroy
DWC_Auth_Destroy: ; 0x022DBF08
	stmdb sp!, {r4, lr}
	ldr r0, _022DBF58 ; =DWCauthingamesncheckresult
	ldr r0, [r0, #8]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	add r1, r0, #0x1000
	ldr r0, [r1, #0x314]
	ldr r4, [r1, #0x210]
	cmp r0, #0
	beq _022DBF34
	bl DWC_Http_Destroy
_022DBF34:
	ldr r1, _022DBF58 ; =DWCauthingamesncheckresult
	ldr r0, _022DBF5C ; =ov00_02318C1C
	ldr r1, [r1, #8]
	mov r2, #0
	blx r4
	ldr r0, _022DBF58 ; =DWCauthingamesncheckresult
	mov r1, #0
	str r1, [r0, #8]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DBF58: .word DWCauthingamesncheckresult
_022DBF5C: .word ov00_02318C1C
	arm_func_end DWC_Auth_Destroy

	arm_func_start DWC_Auth_Join
DWC_Auth_Join: ; 0x022DBF60
	stmdb sp!, {r3, lr}
	ldr r0, _022DBF8C ; =DWCauthingamesncheckresult
	ldr r1, [r0, #8]
	add r0, r1, #0x1000
	ldr r0, [r0, #0x384]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	add r0, r1, #0x318
	add r0, r0, #0x1000
	bl OS_JoinThread
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DBF8C: .word DWCauthingamesncheckresult
	arm_func_end DWC_Auth_Join

	arm_func_start DWC_Auth_GetError
DWC_Auth_GetError: ; 0x022DBF90
	stmdb sp!, {r4, lr}
	ldr r0, _022DBFD8 ; =DWCauthingamesncheckresult
	ldr r0, [r0, #8]
	cmp r0, #0
	moveq r0, #0x16
	ldmeqia sp!, {r4, pc}
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_LockMutex
	ldr r0, _022DBFD8 ; =DWCauthingamesncheckresult
	ldr r1, [r0, #8]
	add r0, r1, #0x3d8
	add r1, r1, #0x1000
	add r0, r0, #0x1000
	ldr r4, [r1, #4]
	bl OS_UnlockMutex
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DBFD8: .word DWCauthingamesncheckresult
	arm_func_end DWC_Auth_GetError

	arm_func_start DWC_Auth_GetResult
DWC_Auth_GetResult: ; 0x022DBFDC
	stmdb sp!, {r4, lr}
	ldr r1, _022DC058 ; =DWCauthingamesncheckresult
	mov r4, r0
	ldr r1, [r1, #8]
	cmp r1, #0
	bne _022DC000
	mov r1, #0
	mov r2, #0x1c4
	bl MI_CpuFill8
_022DC000:
	ldr r0, _022DC058 ; =DWCauthingamesncheckresult
	mov r1, r4
	ldr r0, [r0, #8]
	mov r2, #0x1c4
	add r0, r0, #8
	add r0, r0, #0x1000
	bl MI_CpuCopy8
	ldr r1, [r4]
	ldr r0, _022DC05C ; =0x00004E20
	cmp r1, r0
	blt _022DC038
	ldr r0, _022DC060 ; =0x00007530
	cmp r1, r0
	blt _022DC040
_022DC038:
	ldr r0, _022DC064 ; =0x00005206
	str r0, [r4]
_022DC040:
	ldr r1, [r4]
	ldr r0, _022DC068 ; =0x00004E84
	cmp r1, r0
	rsbge r0, r1, #0
	strge r0, [r4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DC058: .word DWCauthingamesncheckresult
_022DC05C: .word 0x00004E20
_022DC060: .word 0x00007530
_022DC064: .word 0x00005206
_022DC068: .word 0x00004E84
	arm_func_end DWC_Auth_GetResult

	arm_func_start DWCi_Auth_Start
DWCi_Auth_Start: ; 0x022DC06C
	stmdb sp!, {r4, lr}
	ldr r1, _022DC164 ; =ov00_02318BC8
	mov r4, r0
	ldr r0, [r1]
	ldr r1, _022DC168 ; =ov00_02318C2C
	bl strcmp
	cmp r0, #0
	ldrne r0, _022DC164 ; =ov00_02318BC8
	movne r1, #1
	strne r1, [r0, #0x14]
	ldr r0, _022DC16C ; =DWCauthingamesncheckresult
	ldr r2, _022DC164 ; =ov00_02318BC8
	ldr r0, [r0, #8]
	ldr r1, _022DC170 ; =ov00_02318BC8
	add r0, r0, #0x1000
	ldr r3, [r0, #0x20c]
	str r3, [r2, #0xc]
	ldr r3, [r0, #0x210]
	str r3, [r2, #0x10]
	ldr r0, [r0, #0x314]
	bl DWC_Http_Create
	cmp r0, #0
	movne r0, #4
	ldmneia sp!, {r4, pc}
	cmp r4, #1
	bne _022DC0DC
	ldr r0, _022DC174 ; =ov00_02326CC0
	bl DWCi_BM_GetWiFiInfo
_022DC0DC:
	ldr r0, _022DC16C ; =DWCauthingamesncheckresult
	ldr r1, [r0, #8]
	add r0, r1, #0x1000
	add r2, r1, #0x1cc
	ldr r0, [r0, #0x314]
	add r1, r1, #0x1200
	add r2, r2, #0x1000
	bl DWCi_Auth_Prepare_FirstPost
	ldr r2, _022DC16C ; =DWCauthingamesncheckresult
	ldr r1, [r2, #8]
	add r1, r1, #0x1000
	str r0, [r1, #4]
	ldr r0, [r2, #8]
	add r0, r0, #0x1000
	ldr r1, [r0, #4]
	cmp r1, #0
	movne r0, #4
	ldmneia sp!, {r4, pc}
	ldr r0, [r0, #0x314]
	bl DWC_Http_FinishHeader
	cmp r0, #0
	movne r0, #4
	ldmneia sp!, {r4, pc}
	ldr r0, _022DC178 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	bl OS_GetThreadPriority
	ldr r1, _022DC16C ; =DWCauthingamesncheckresult
	ldr r2, [r1, #8]
	sub r1, r0, #1
	add r0, r2, #0x1000
	ldr r0, [r0, #0x314]
	bl DWC_Http_StartThread
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DC164: .word ov00_02318BC8
_022DC168: .word ov00_02318C2C
_022DC16C: .word DWCauthingamesncheckresult
_022DC170: .word ov00_02318BC8
_022DC174: .word ov00_02326CC0
_022DC178: .word OSi_ThreadInfo
	arm_func_end DWCi_Auth_Start

	arm_func_start DWCi_Auth_Thread
DWCi_Auth_Thread: ; 0x022DC17C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r8, #0
_022DC184:
	ldr r0, _022DC420 ; =DWCauthingamesncheckresult
	ldr r0, [r0, #8]
	add r0, r0, #0x1000
	ldr r1, [r0, #0x314]
	add r0, r1, #0x1000
	ldr r0, [r0, #0xba4]
	cmp r0, #0
	beq _022DC1B0
	add r0, r1, #0x338
	add r0, r0, #0x1800
	bl OS_JoinThread
_022DC1B0:
	ldr r2, _022DC420 ; =DWCauthingamesncheckresult
	ldr r0, [r2, #8]
	add r0, r0, #0x1000
	ldr r1, [r0, #0x314]
	add r1, r1, #0x1000
	ldr r1, [r1, #0x20]
	cmp r1, #8
	beq _022DC24C
	ldr r1, _022DC424 ; =0x00004E84
	str r1, [r0, #8]
	ldr r0, [r2, #8]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x314]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x20]
	cmp r0, #7
	bne _022DC200
	mov r0, #0x14
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC200:
	cmp r8, #2
	ble _022DC23C
	cmp r0, #2
	bne _022DC21C
	mov r0, #9
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC21C:
	cmp r0, #3
	bne _022DC230
	mov r0, #0xb
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC230:
	mov r0, #0xd
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC23C:
	mov r0, #1
	add r8, r8, #1
	str r0, [sp]
	b _022DC2BC
_022DC24C:
	bl DWCi_Auth_ParseHttp
	cmp r0, #0x10
	beq _022DC274
	cmp r0, #0x11
	beq _022DC298
	cmp r0, #0x15
	bne _022DC2A0
	mov r0, #0x15
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC274:
	cmp r8, #2
	ble _022DC288
	mov r0, #0x10
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC288:
	mov r0, #0
	add r8, r8, #1
	str r0, [sp]
	b _022DC2BC
_022DC298:
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC2A0:
	cmp r8, #2
	blt _022DC2B0
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC2B0:
	mov r0, #1
	add r8, r8, #1
	str r0, [sp]
_022DC2BC:
	bl OS_GetTick
	mov sb, r0
	mov sl, r1
	bl OS_GetTick
	subs r2, r0, sb
	sbc r0, r1, sl
	mov r1, r0, lsl #6
	orr r1, r1, r2, lsr #26
	mov r0, r2, lsl #6
	ldr r2, _022DC428 ; =0x000082EA
	mov r3, #0
	bl _ll_udiv
	cmp r1, #0
	ldr r7, _022DC42C ; =0x00001388
	cmpeq r0, r7
	bhs _022DC39C
	mov fp, #0
	ldr r6, _022DC428 ; =0x000082EA
	ldr r5, _022DC420 ; =DWCauthingamesncheckresult
	mov r4, fp
_022DC30C:
	ldr r0, [r5, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_LockMutex
	ldr r2, [r5, #8]
	add r0, r2, #0x1000
	ldr r1, [r0, #0x3f0]
	cmp r1, #1
	bne _022DC358
	ldr r2, _022DC424 ; =0x00004E84
	ldr r1, _022DC420 ; =DWCauthingamesncheckresult
	str r2, [r0, #8]
	ldr r0, [r1, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_UnlockMutex
	mov r0, #0x14
	bl DWCi_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC358:
	add r0, r2, #0x3d8
	add r0, r0, #0x1000
	bl OS_UnlockMutex
	mov r0, r7
	bl OS_Sleep
	bl OS_GetTick
	subs r2, r0, sb
	sbc r0, r1, sl
	mov r1, r0, lsl #6
	orr r1, r1, r2, lsr #26
	mov r0, r2, lsl #6
	mov r2, r6
	mov r3, fp
	bl _ll_udiv
	cmp r1, r4
	cmpeq r0, r7
	blo _022DC30C
_022DC39C:
	ldr r0, _022DC420 ; =DWCauthingamesncheckresult
	ldr r0, [r0, #8]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x314]
	bl DWC_Http_Destroy
	ldr r0, _022DC420 ; =DWCauthingamesncheckresult
	ldr r0, [r0, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_LockMutex
	ldr r0, [sp]
	bl DWCi_Auth_Start
	ldr r2, _022DC420 ; =DWCauthingamesncheckresult
	ldr r1, [r2, #8]
	add r1, r1, #0x1000
	str r0, [r1, #4]
	ldr r3, [r2, #8]
	add r0, r3, #0x1000
	ldr r1, [r0, #4]
	cmp r1, #0
	beq _022DC40C
	ldr r1, _022DC424 ; =0x00004E84
	str r1, [r0, #8]
	ldr r0, [r2, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_UnlockMutex
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC40C:
	add r0, r3, #0x3d8
	add r0, r0, #0x1000
	bl OS_UnlockMutex
	b _022DC184
_022DC41C:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022DC420: .word DWCauthingamesncheckresult
_022DC424: .word 0x00004E84
_022DC428: .word 0x000082EA
_022DC42C: .word 0x00001388
	arm_func_end DWCi_Auth_Thread

	arm_func_start DWCi_Auth_ParseHttp
DWCi_Auth_ParseHttp: ; 0x022DC430
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _022DC5E8 ; =DWCauthingamesncheckresult
	mov r1, #0
	ldr r0, [r0, #8]
	add r2, r0, #0x1000
	ldr r0, [r2, #0x314]
	ldr r4, [r2, #0x20c]
	ldr r5, [r2, #0x210]
	bl DWC_Http_ParseResult
	cmp r0, #1
	beq _022DC478
	ldr r0, _022DC5E8 ; =DWCauthingamesncheckresult
	ldr r2, _022DC5EC ; =0x00004E84
	ldr r1, [r0, #8]
	mov r0, #0xe
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC478:
	bl DWCi_Auth_FillResult
	cmp r0, #0
	movne r0, #0xe
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r0, _022DC5E8 ; =DWCauthingamesncheckresult
	ldr r1, _022DC5EC ; =0x00004E84
	ldr r0, [r0, #8]
	add r0, r0, #0x1000
	ldr r2, [r0, #8]
	cmp r2, r1
	bge _022DC538
	sub r0, r1, #0x62
	cmp r2, r0
	bne _022DC530
	ldr r0, _022DC5F0 ; =ov00_02318C4C
	ldr r1, _022DC5F4 ; =0x0000071F
	blx r4
	movs r4, r0
	bne _022DC4E0
	ldr r0, _022DC5E8 ; =DWCauthingamesncheckresult
	ldr r2, _022DC5EC ; =0x00004E84
	ldr r1, [r0, #8]
	mov r0, #2
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC4E0:
	add r1, r4, #0x1f
	ldr r0, _022DC5F8 ; =ov00_02326CC0
	bic r1, r1, #0x1f
	bl DWCi_AUTH_UpDateWiFiID
	cmp r0, #1
	mov r2, #0
	beq _022DC524
	ldr r0, _022DC5FC ; =ov00_02318C5C
	mov r1, r4
	blx r5
	ldr r0, _022DC5E8 ; =DWCauthingamesncheckresult
	ldr r2, _022DC5EC ; =0x00004E84
	ldr r1, [r0, #8]
	mov r0, #0xf
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC524:
	ldr r0, _022DC5FC ; =ov00_02318C5C
	mov r1, r4
	blx r5
_022DC530:
	mov r0, #0x15
	ldmia sp!, {r3, r4, r5, pc}
_022DC538:
	add r0, r1, #4
	cmp r2, r0
	beq _022DC554
	add r0, r1, #8
	cmp r2, r0
	beq _022DC578
	b _022DC5E0
_022DC554:
	ldr r0, _022DC5F8 ; =ov00_02326CC0
	bl DWCi_AUTH_RemakeWiFiID
	ldr r0, _022DC5E8 ; =DWCauthingamesncheckresult
	ldr r2, _022DC600 ; =0x00004E88
	ldr r1, [r0, #8]
	mov r0, #0x10
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC578:
	ldr r0, _022DC5F0 ; =ov00_02318C4C
	mov r1, #0x700
	blx r4
	movs r4, r0
	bne _022DC5A8
	ldr r0, _022DC5E8 ; =DWCauthingamesncheckresult
	ldr r2, _022DC604 ; =0x00004E8C
	ldr r1, [r0, #8]
	mov r0, #0x11
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC5A8:
	add r0, r4, #0x1f
	bic r0, r0, #0x1f
	bl DWCi_AUTH_MakeWiFiID
	ldr r0, _022DC5FC ; =ov00_02318C5C
	mov r1, r4
	mov r2, #0
	blx r5
	ldr r0, _022DC5E8 ; =DWCauthingamesncheckresult
	ldr r2, _022DC604 ; =0x00004E8C
	ldr r1, [r0, #8]
	mov r0, #0x11
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC5E0:
	mov r0, #0x12
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DC5E8: .word DWCauthingamesncheckresult
_022DC5EC: .word 0x00004E84
_022DC5F0: .word ov00_02318C4C
_022DC5F4: .word 0x0000071F
_022DC5F8: .word ov00_02326CC0
_022DC5FC: .word ov00_02318C5C
_022DC600: .word 0x00004E88
_022DC604: .word 0x00004E8C
	arm_func_end DWCi_Auth_ParseHttp

	arm_func_start DWCi_Auth_FillResult
DWCi_Auth_FillResult: ; 0x022DC608
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _022DC8A0 ; =DWCauthingamesncheckresult
	mov r1, #0
	ldr r0, [r0, #8]
	str r1, [sp]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x314]
	ldr r1, _022DC8A4 ; =ov00_02318C68
	bl DWC_Http_GetResult
	str r0, [sp]
	cmp r0, #0
	beq _022DC63C
	bl DWC_Auth_SetNasTimeDiff
_022DC63C:
	ldr r0, _022DC8A0 ; =DWCauthingamesncheckresult
	mov r2, #0
	ldr r1, [r0, #8]
	ldr r0, _022DC8A8 ; =_022BCA70
	str r2, [sp]
	str r2, [r0]
	add r0, r1, #0x1000
	ldr r0, [r0, #0x314]
	ldr r1, _022DC8AC ; =ov00_02318C70
	bl DWC_Http_GetResult
	bl atoi
	ldr r1, _022DC8A8 ; =_022BCA70
	ldr r1, [r1]
	cmp r1, #0x22
	bne _022DC694
	ldr r0, _022DC8A0 ; =DWCauthingamesncheckresult
	ldr r2, _022DC8B0 ; =0x00004E85
	ldr r1, [r0, #8]
	mov r0, #0xc
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC694:
	cmp r0, #0xc8
	beq _022DC6BC
	ldr r1, _022DC8A0 ; =DWCauthingamesncheckresult
	add r0, r0, #0x1d8
	ldr r1, [r1, #8]
	add r2, r0, #0x5800
	add r0, r1, #0x1000
	str r2, [r0, #8]
	mov r0, #0x12
	ldmia sp!, {r3, r4, r5, pc}
_022DC6BC:
	ldr r0, _022DC8A0 ; =DWCauthingamesncheckresult
	ldr r1, _022DC8B4 ; =ov00_02318C7C
	ldr r2, [r0, #8]
	mov r3, #4
	add r0, r2, #0x1000
	add r2, r2, #0xc
	ldr r0, [r0, #0x314]
	add r2, r2, #0x1000
	bl DWC_Http_GetBase64DecodedResult
	cmp r0, #0
	bgt _022DC704
	ldr r0, _022DC8A0 ; =DWCauthingamesncheckresult
	ldr r2, _022DC8B0 ; =0x00004E85
	ldr r1, [r0, #8]
	mov r0, #0xe
	add r1, r1, #0x1000
	str r2, [r1, #8]
	ldmia sp!, {r3, r4, r5, pc}
_022DC704:
	ldr r0, _022DC8A0 ; =DWCauthingamesncheckresult
	add r1, sp, #0
	ldr r0, [r0, #8]
	mov r2, #0xa
	add r0, r0, #0xc
	add r0, r0, #0x1000
	bl strtol
	ldr r1, _022DC8A0 ; =DWCauthingamesncheckresult
	mov r4, r0
	ldr r5, [r1, #8]
	add r0, r5, #0xc
	add r0, r0, #0x1000
	bl strlen
	add r1, r5, #0xc
	add r1, r1, #0x1000
	ldr r2, [sp]
	add r0, r1, r0
	cmp r2, r0
	beq _022DC764
	ldr r1, _022DC8B0 ; =0x00004E85
	add r0, r5, #0x1000
	str r1, [r0, #8]
	mov r0, #0xc
	ldmia sp!, {r3, r4, r5, pc}
_022DC764:
	add r0, r4, #0xe20
	add r1, r0, #0x4000
	add r0, r5, #0x1000
	str r1, [r0, #8]
	cmp r4, #0x64
	bge _022DC898
	ldr r5, _022DC8A0 ; =DWCauthingamesncheckresult
	mov r0, #0
	ldr r2, [r5, #8]
	ldr r1, _022DC8B8 ; =ov00_02318C88
	add r2, r2, #0x1000
	strb r0, [r2, #0x52]
	ldr r2, [r5, #8]
	ldr r3, _022DC8BC ; =0x0000012D
	add r2, r2, #0x1000
	strb r0, [r2, #0x1f]
	ldr r2, [r5, #8]
	add r2, r2, #0x1000
	strb r0, [r2, #0x17f]
	ldr r2, [r5, #8]
	add r2, r2, #0x1000
	strb r0, [r2, #0x10]
	ldr r2, [r5, #8]
	add r2, r2, #0x1000
	strb r0, [r2, #0x188]
	ldr r2, [r5, #8]
	add r0, r2, #0x1000
	add r2, r2, #0x52
	ldr r0, [r0, #0x314]
	add r2, r2, #0x1000
	bl DWC_Http_GetBase64DecodedResult
	mov r0, r5
	ldr r2, [r0, #8]
	ldr r1, _022DC8C0 ; =ov00_02318C90
	add r0, r2, #0x1000
	add r2, r2, #0x1f
	ldr r0, [r0, #0x314]
	mov r3, #0x33
	add r2, r2, #0x1000
	bl DWC_Http_GetBase64DecodedResult
	mov r0, r5
	ldr r2, [r0, #8]
	ldr r1, _022DC8C4 ; =ov00_02318C98
	add r0, r2, #0x1000
	add r2, r2, #0x7f
	ldr r0, [r0, #0x314]
	mov r3, #9
	add r2, r2, #0x1100
	bl DWC_Http_GetBase64DecodedResult
	mov r0, r5
	ldr r2, [r0, #8]
	ldr r1, _022DC8C8 ; =ov00_02318CA4
	add r0, r2, #0x1000
	add r2, r2, #0x10
	ldr r0, [r0, #0x314]
	mov r3, #0xf
	add r2, r2, #0x1000
	bl DWC_Http_GetBase64DecodedResult
	mov r0, r5
	ldr r2, [r0, #8]
	ldr r1, _022DC8CC ; =ov00_02318CB0
	add r0, r2, #0x1000
	add r2, r2, #0x188
	ldr r0, [r0, #0x314]
	mov r3, #0x41
	add r2, r2, #0x1000
	bl DWC_Http_GetRawResult
	mov r1, r5
	ldr r0, [r1, #8]
	mov r2, #0
	add r0, r0, #0x1000
	cmp r4, #0x28
	strb r2, [r0, #0x1b3]
	movne r0, #1
	strne r0, [r1]
	moveq r0, #2
	streq r0, [r1]
_022DC898:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DC8A0: .word DWCauthingamesncheckresult
_022DC8A4: .word ov00_02318C68
_022DC8A8: .word _022BCA70
_022DC8AC: .word ov00_02318C70
_022DC8B0: .word 0x00004E85
_022DC8B4: .word ov00_02318C7C
_022DC8B8: .word ov00_02318C88
_022DC8BC: .word 0x0000012D
_022DC8C0: .word ov00_02318C90
_022DC8C4: .word ov00_02318C98
_022DC8C8: .word ov00_02318CA4
_022DC8CC: .word ov00_02318CB0
	arm_func_end DWCi_Auth_FillResult

	arm_func_start DWCi_Auth_Prepare_FirstPost
DWCi_Auth_Prepare_FirstPost: ; 0x022DC8D0
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x94
	ldr r3, _022DCA4C ; =DWCauthingamesncheckresult
	mov r4, r0
	ldr r0, [r3, #0x10]
	ldr r3, [r3, #0xc]
	cmp r0, #0
	mov r6, r1
	mov r5, r2
	cmpeq r3, #0
	bne _022DC92C
	ldr r0, _022DCA50 ; =ov00_02318CBC
	bl strlen
	mov r3, r0
	ldr r1, _022DCA54 ; =ov00_02318CC8
	ldr r2, _022DCA50 ; =ov00_02318CBC
	mov r0, r4
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	beq _022DC984
	add sp, sp, #0x94
	mov r0, #8
	ldmia sp!, {r3, r4, r5, r6, pc}
_022DC92C:
	ldr r0, _022DCA58 ; =ov00_02318CD0
	bl strlen
	mov r3, r0
	ldr r1, _022DCA54 ; =ov00_02318CC8
	ldr r2, _022DCA58 ; =ov00_02318CD0
	mov r0, r4
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x94
	movne r0, #8
	ldmneia sp!, {r3, r4, r5, r6, pc}
	mov r0, r6
	bl strlen
	mov r3, r0
	ldr r1, _022DCA5C ; =ov00_02318CD8
	mov r0, r4
	mov r2, r6
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x94
	movne r0, #8
	ldmneia sp!, {r3, r4, r5, r6, pc}
_022DC984:
	ldr r1, _022DCA60 ; =ov00_02326CC0
	add r0, sp, #0
	bl DWC_Auth_GetCalInfoFromWiFiInfo
	cmp r0, #0
	addeq sp, sp, #0x94
	moveq r0, #5
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r0, _022DCA64 ; =ov00_02326CDC
	add r1, sp, #0
	ldr r2, [r0]
	mov r0, r4
	bl DWC_Auth_SetCalInfoToHttp
	cmp r0, #0
	addeq sp, sp, #0x94
	moveq r0, #8
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r0, _022DCA4C ; =DWCauthingamesncheckresult
	ldr r0, [r0, #4]
	cmp r0, #1
	bne _022DCA00
	ldr r0, _022DCA68 ; =ov00_02318CE0
	bl strlen
	mov r3, r0
	ldr r1, _022DCA6C ; =ov00_02318CE4
	ldr r2, _022DCA68 ; =ov00_02318CE0
	mov r0, r4
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x94
	movne r0, #8
	ldmneia sp!, {r3, r4, r5, r6, pc}
_022DCA00:
	mov r0, r5
	bl wcslen
	cmp r0, #0
	beq _022DCA40
	mov r0, r5
	bl wcslen
	mov r3, r0
	ldr r1, _022DCA70 ; =ov00_02318CEC
	mov r0, r4
	mov r2, r5
	mov r3, r3, lsl #1
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x94
	movne r0, #8
	ldmneia sp!, {r3, r4, r5, r6, pc}
_022DCA40:
	mov r0, #0
	add sp, sp, #0x94
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_022DCA4C: .word DWCauthingamesncheckresult
_022DCA50: .word ov00_02318CBC
_022DCA54: .word ov00_02318CC8
_022DCA58: .word ov00_02318CD0
_022DCA5C: .word ov00_02318CD8
_022DCA60: .word ov00_02326CC0
_022DCA64: .word ov00_02326CDC
_022DCA68: .word ov00_02318CE0
_022DCA6C: .word ov00_02318CE4
_022DCA70: .word ov00_02318CEC
	arm_func_end DWCi_Auth_Prepare_FirstPost

	arm_func_start DWCi_Auth_SetError
DWCi_Auth_SetError: ; 0x022DCA74
	stmdb sp!, {r4, lr}
	ldr r1, _022DCAB4 ; =DWCauthingamesncheckresult
	mov r4, r0
	ldr r0, [r1, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_LockMutex
	ldr r1, _022DCAB4 ; =DWCauthingamesncheckresult
	ldr r0, [r1, #8]
	add r0, r0, #0x1000
	str r4, [r0, #4]
	ldr r0, [r1, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_UnlockMutex
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DCAB4: .word DWCauthingamesncheckresult
	arm_func_end DWCi_Auth_SetError

