	.include "asm/macros.inc"
	.include "overlay_00_022DBC84.inc"

	.text

	arm_func_start DWC_Auth_SetCustomNas
DWC_Auth_SetCustomNas: ; 0x022DBC84
	ldr r1, _022DBC90 ; =ov00_02318BC8
	str r0, [r1]
	bx lr
	.align 2, 0
_022DBC90: .word ov00_02318BC8
	arm_func_end DWC_Auth_SetCustomNas

	arm_func_start DWC_Auth_GetCustomNas
DWC_Auth_GetCustomNas: ; 0x022DBC94
	ldr r0, _022DBCA0 ; =ov00_02318BC8
	ldr r0, [r0]
	bx lr
	.align 2, 0
_022DBCA0: .word ov00_02318BC8
	arm_func_end DWC_Auth_GetCustomNas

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
	bl Dwci_Auth_Start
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
	bl Dwci_Auth_StartThread
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DBDB8: .word DWCauthingamesncheckresult
_022DBDBC: .word ov00_02318C0C
_022DBDC0: .word 0x000013F4
_022DBDC4: .word 0x00004E84
	arm_func_end DWC_Auth_Create

	arm_func_start Dwci_Auth_StartThread
Dwci_Auth_StartThread: ; 0x022DBDC8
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
	ldr r1, _022DBE74 ; =Dwci_Auth_Thread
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
_022DBE74: .word Dwci_Auth_Thread
_022DBE78: .word ov00_02326CBC
	arm_func_end Dwci_Auth_StartThread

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
	bl Dwc_Http_Abort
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
	bl Dwc_Http_Destroy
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

	arm_func_start Dwc_Auth_Join
Dwc_Auth_Join: ; 0x022DBF60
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
	arm_func_end Dwc_Auth_Join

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

	arm_func_start Dwci_Auth_Start
Dwci_Auth_Start: ; 0x022DC06C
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
	bl Dwc_Http_Create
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
	bl Dwci_Auth_Prepare_FirstPost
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
	bl Dwc_Http_FinishHeader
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
	bl Dwc_Http_StartThread
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DC164: .word ov00_02318BC8
_022DC168: .word ov00_02318C2C
_022DC16C: .word DWCauthingamesncheckresult
_022DC170: .word ov00_02318BC8
_022DC174: .word ov00_02326CC0
_022DC178: .word OSi_ThreadInfo
	arm_func_end Dwci_Auth_Start

	arm_func_start Dwci_Auth_Thread
Dwci_Auth_Thread: ; 0x022DC17C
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
	bl Dwci_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC200:
	cmp r8, #2
	ble _022DC23C
	cmp r0, #2
	bne _022DC21C
	mov r0, #9
	bl Dwci_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC21C:
	cmp r0, #3
	bne _022DC230
	mov r0, #0xb
	bl Dwci_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC230:
	mov r0, #0xd
	bl Dwci_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC23C:
	mov r0, #1
	add r8, r8, #1
	str r0, [sp]
	b _022DC2BC
_022DC24C:
	bl Dwci_Auth_ParseHttp
	cmp r0, #0x10
	beq _022DC274
	cmp r0, #0x11
	beq _022DC298
	cmp r0, #0x15
	bne _022DC2A0
	mov r0, #0x15
	bl Dwci_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC274:
	cmp r8, #2
	ble _022DC288
	mov r0, #0x10
	bl Dwci_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC288:
	mov r0, #0
	add r8, r8, #1
	str r0, [sp]
	b _022DC2BC
_022DC298:
	bl Dwci_Auth_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DC2A0:
	cmp r8, #2
	blt _022DC2B0
	bl Dwci_Auth_SetError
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
	bl Dwci_Auth_SetError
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
	bl Dwc_Http_Destroy
	ldr r0, _022DC420 ; =DWCauthingamesncheckresult
	ldr r0, [r0, #8]
	add r0, r0, #0x3d8
	add r0, r0, #0x1000
	bl OS_LockMutex
	ldr r0, [sp]
	bl Dwci_Auth_Start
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
	arm_func_end Dwci_Auth_Thread

	arm_func_start Dwci_Auth_ParseHttp
Dwci_Auth_ParseHttp: ; 0x022DC430
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _022DC5E8 ; =DWCauthingamesncheckresult
	mov r1, #0
	ldr r0, [r0, #8]
	add r2, r0, #0x1000
	ldr r0, [r2, #0x314]
	ldr r4, [r2, #0x20c]
	ldr r5, [r2, #0x210]
	bl Dwc_Http_ParseResult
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
	bl Dwci_Auth_FillResult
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
	arm_func_end Dwci_Auth_ParseHttp

	arm_func_start Dwci_Auth_FillResult
Dwci_Auth_FillResult: ; 0x022DC608
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _022DC8A0 ; =DWCauthingamesncheckresult
	mov r1, #0
	ldr r0, [r0, #8]
	str r1, [sp]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x314]
	ldr r1, _022DC8A4 ; =ov00_02318C68
	bl Dwc_Http_GetResult
	str r0, [sp]
	cmp r0, #0
	beq _022DC63C
	bl Dwc_Auth_SetNasTimeDiff
_022DC63C:
	ldr r0, _022DC8A0 ; =DWCauthingamesncheckresult
	mov r2, #0
	ldr r1, [r0, #8]
	ldr r0, _022DC8A8 ; =errno
	str r2, [sp]
	str r2, [r0]
	add r0, r1, #0x1000
	ldr r0, [r0, #0x314]
	ldr r1, _022DC8AC ; =ov00_02318C70
	bl Dwc_Http_GetResult
	bl atoi
	ldr r1, _022DC8A8 ; =errno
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
	bl Dwc_Http_GetBase64DecodedResult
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
	bl Dwc_Http_GetBase64DecodedResult
	mov r0, r5
	ldr r2, [r0, #8]
	ldr r1, _022DC8C0 ; =ov00_02318C90
	add r0, r2, #0x1000
	add r2, r2, #0x1f
	ldr r0, [r0, #0x314]
	mov r3, #0x33
	add r2, r2, #0x1000
	bl Dwc_Http_GetBase64DecodedResult
	mov r0, r5
	ldr r2, [r0, #8]
	ldr r1, _022DC8C4 ; =ov00_02318C98
	add r0, r2, #0x1000
	add r2, r2, #0x7f
	ldr r0, [r0, #0x314]
	mov r3, #9
	add r2, r2, #0x1100
	bl Dwc_Http_GetBase64DecodedResult
	mov r0, r5
	ldr r2, [r0, #8]
	ldr r1, _022DC8C8 ; =ov00_02318CA4
	add r0, r2, #0x1000
	add r2, r2, #0x10
	ldr r0, [r0, #0x314]
	mov r3, #0xf
	add r2, r2, #0x1000
	bl Dwc_Http_GetBase64DecodedResult
	mov r0, r5
	ldr r2, [r0, #8]
	ldr r1, _022DC8CC ; =ov00_02318CB0
	add r0, r2, #0x1000
	add r2, r2, #0x188
	ldr r0, [r0, #0x314]
	mov r3, #0x41
	add r2, r2, #0x1000
	bl Dwc_Http_GetRawResult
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
_022DC8A8: .word errno
_022DC8AC: .word ov00_02318C70
_022DC8B0: .word 0x00004E85
_022DC8B4: .word ov00_02318C7C
_022DC8B8: .word ov00_02318C88
_022DC8BC: .word 0x0000012D
_022DC8C0: .word ov00_02318C90
_022DC8C4: .word ov00_02318C98
_022DC8C8: .word ov00_02318CA4
_022DC8CC: .word ov00_02318CB0
	arm_func_end Dwci_Auth_FillResult

	arm_func_start Dwci_Auth_Prepare_FirstPost
Dwci_Auth_Prepare_FirstPost: ; 0x022DC8D0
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
	bl Dwc_Http_Add_PostBase64Item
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
	bl Dwc_Http_Add_PostBase64Item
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
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x94
	movne r0, #8
	ldmneia sp!, {r3, r4, r5, r6, pc}
_022DC984:
	ldr r1, _022DCA60 ; =ov00_02326CC0
	add r0, sp, #0
	bl Dwc_Auth_GetCalInfoFromWiFiInfo
	cmp r0, #0
	addeq sp, sp, #0x94
	moveq r0, #5
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r0, _022DCA64 ; =ov00_02326CDC
	add r1, sp, #0
	ldr r2, [r0]
	mov r0, r4
	bl Dwc_Auth_SetCalInfoToHttp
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
	bl Dwc_Http_Add_PostBase64Item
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
	bl Dwc_Http_Add_PostBase64Item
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
	arm_func_end Dwci_Auth_Prepare_FirstPost

	arm_func_start Dwci_Auth_SetError
Dwci_Auth_SetError: ; 0x022DCA74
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
	arm_func_end Dwci_Auth_SetError

	arm_func_start Dwc_Auth_GetCalInfoFromNVram
Dwc_Auth_GetCalInfoFromNVram: ; 0x022DCAB8
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x14
	mov r4, r0
	add r0, sp, #0
	bl DWCi_BM_GetWiFiInfo
	add r1, sp, #0
	mov r0, r4
	bl Dwc_Auth_GetCalInfoFromWiFiInfo
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, pc}
	arm_func_end Dwc_Auth_GetCalInfoFromNVram

	arm_func_start Dwc_Auth_GetCalInfoFromWiFiInfo
Dwc_Auth_GetCalInfoFromWiFiInfo: ; 0x022DCAE0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x8c
	mov r6, r1
	mov r1, #0
	mov r2, #0x94
	mov r4, r0
	bl MI_CpuFill8
	ldmia r6, {r3, r5}
	cmp r5, #0
	cmpeq r3, #0
	mov r1, #0xe
	beq _022DCB24
	ldr r2, _022DCD70 ; =ov00_02318CF8
	mov r0, r4
	str r5, [sp]
	bl OS_SNPrintf
	b _022DCB3C
_022DCB24:
	ldr r3, [r6, #8]
	ldr r5, [r6, #0xc]
	ldr r2, _022DCD70 ; =ov00_02318CF8
	mov r0, r4
	str r5, [sp]
	bl OS_SNPrintf
_022DCB3C:
	ldrh r3, [r6, #0x10]
	ldr r2, _022DCD74 ; =ov00_02318D00
	add r0, r4, #0xe
	mov r1, #7
	bl OS_SNPrintf
	ldr r0, _022DCD78 ; =0x027FFE0C
	ldrb r0, [r0]
	cmp r0, #0
	bne _022DCB64
	bl OS_Terminate
_022DCB64:
	ldr r0, _022DCD78 ; =0x027FFE0C
	add r1, r4, #0x15
	mov r2, #4
	bl MI_CpuCopy8
	ldr r0, _022DCD7C ; =0x027FFE10
	ldrb r0, [r0]
	cmp r0, #0
	bne _022DCB88
	bl OS_Terminate
_022DCB88:
	ldr r0, _022DCD7C ; =0x027FFE10
	add r1, r4, #0x1a
	mov r2, #2
	bl MI_CpuCopy8
	mov r1, #0x30
	add r0, sp, #0x16
	strb r1, [r4, #0x1d]
	bl OS_GetMacAddress
	ldr r5, _022DCD80 ; =ov00_02318D08
	add r7, sp, #0x16
	add r8, r4, #0x1f
	mov r6, #0
_022DCBB8:
	ldrb r2, [r7], #1
	mov r0, r8
	mov r1, r5
	bl OS_SPrintf
	add r6, r6, #1
	cmp r6, #6
	add r8, r8, #2
	blt _022DCBB8
	add r0, sp, #0x38
	bl OS_GetOwnerInfo
	ldrb r0, [sp, #0x38]
	ldr r2, _022DCD80 ; =ov00_02318D08
	mov r1, #3
	cmp r0, #8
	movhs r0, #1
	strhsb r0, [sp, #0x38]
	ldrb r3, [sp, #0x38]
	add r0, r4, #0x2c
	bl OS_SNPrintf
	add r0, sp, #0x3c
	add r1, r4, #0x7e
	mov r2, #0x14
	bl MI_CpuCopy8
	ldrb r1, [sp, #0x3b]
	ldr r2, _022DCD84 ; =ov00_02318D10
	add r0, r4, #0x2f
	str r1, [sp]
	ldrb r3, [sp, #0x3a]
	mov r1, #5
	bl OS_SNPrintf
	add r0, sp, #0x28
	add r1, sp, #0x1c
	bl RTC_GetDateTime
	cmp r0, #0
	addne sp, sp, #0x8c
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, pc}
	ldr r0, [sp, #0x2c]
	ldr r2, _022DCD88 ; =ov00_02318D1C
	str r0, [sp]
	ldr r1, [sp, #0x30]
	add r0, r4, #0x34
	str r1, [sp, #4]
	ldr r3, [sp, #0x1c]
	mov r1, #0xd
	str r3, [sp, #8]
	ldr r3, [sp, #0x20]
	str r3, [sp, #0xc]
	ldr r3, [sp, #0x24]
	str r3, [sp, #0x10]
	ldr r3, [sp, #0x28]
	bl OS_SNPrintf
	bl OS_DisableInterrupts
	mov r6, r0
	bl WCM_GetApMacAddress
	mov r7, r0
	mov r1, #6
	bl DC_InvalidateRange
	cmp r7, #0
	bne _022DCCBC
	mov r0, r6
	bl OS_RestoreInterrupts
	add sp, sp, #0x8c
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_022DCCBC:
	ldr r5, _022DCD80 ; =ov00_02318D08
	add r8, r4, #0x41
	mov sb, #0
_022DCCC8:
	ldrb r2, [r7, sb]
	mov r0, r8
	mov r1, r5
	bl OS_SPrintf
	add sb, sb, #1
	cmp sb, #6
	add r8, r8, #2
	blt _022DCCC8
	bl DWC_AC_GetApType
	mov r3, r0
	cmp r3, #0xff
	beq _022DCD00
	cmp r3, #0x63
	bls _022DCD04
_022DCD00:
	mov r3, #0x63
_022DCD04:
	ldr r2, _022DCD8C ; =ov00_02318D38
	add r0, r4, #0x6f
	mov r1, #0xe
	bl OS_SNPrintf
	add r0, sp, #0x14
	bl WCM_GetApEssid
	mov r5, r0
	mov r1, #0x20
	bl DC_InvalidateRange
	cmp r5, #0
	bne _022DCD44
	mov r0, r6
	bl OS_RestoreInterrupts
	add sp, sp, #0x8c
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
_022DCD44:
	mov r0, r5
	add r1, r4, #0x4e
	mov r2, #0x20
	bl MI_CpuCopy8
	add r0, r4, #0x72
	bl DWC_AC_GetApSpotInfo
	mov r0, r6
	bl OS_RestoreInterrupts
	mov r0, #1
	add sp, sp, #0x8c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022DCD70: .word ov00_02318CF8
_022DCD74: .word ov00_02318D00
_022DCD78: .word 0x027FFE0C
_022DCD7C: .word 0x027FFE10
_022DCD80: .word ov00_02318D08
_022DCD84: .word ov00_02318D10
_022DCD88: .word ov00_02318D1C
_022DCD8C: .word ov00_02318D38
	arm_func_end Dwc_Auth_GetCalInfoFromWiFiInfo

	arm_func_start Dwc_Auth_SetCalInfoToHttp
Dwc_Auth_SetCalInfoToHttp: ; 0x022DCD90
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x28
	mov r4, r2
	mov r6, r0
	mov r5, r1
	mov ip, #1
	ldr r2, _022DD094 ; =ov00_02318D48
	add r0, sp, #4
	mov r1, #0x21
	mov r3, #3
	str ip, [sp]
	bl OS_SNPrintf
	add r0, sp, #4
	bl strlen
	mov r3, r0
	ldr r1, _022DD098 ; =ov00_02318D54
	mov r0, r6
	add r2, sp, #4
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, r5
	bl strlen
	mov r3, r0
	ldr r1, _022DD09C ; =ov00_02318D5C
	mov r0, r6
	mov r2, r5
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0xe
	bl strlen
	mov r3, r0
	ldr r1, _022DD0A0 ; =ov00_02318D64
	mov r0, r6
	add r2, r5, #0xe
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x41
	bl strlen
	mov r3, r0
	ldr r1, _022DD0A4 ; =ov00_02318D6C
	mov r0, r6
	add r2, r5, #0x41
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x6f
	bl strlen
	mov r3, r0
	ldr r1, _022DD0A8 ; =ov00_02318D74
	mov r0, r6
	add r2, r5, #0x6f
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x15
	bl strlen
	mov r3, r0
	ldr r1, _022DD0AC ; =ov00_02318D7C
	mov r0, r6
	add r2, r5, #0x15
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x1a
	bl strlen
	mov r3, r0
	ldr r1, _022DD0B0 ; =ov00_02318D84
	mov r0, r6
	add r2, r5, #0x1a
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x1d
	bl strlen
	mov r3, r0
	ldr r1, _022DD0B4 ; =ov00_02318D8C
	mov r0, r6
	add r2, r5, #0x1d
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x1f
	bl strlen
	mov r3, r0
	ldr r1, _022DD0B8 ; =ov00_02318D94
	mov r0, r6
	add r2, r5, #0x1f
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x2c
	bl strlen
	mov r3, r0
	ldr r1, _022DD0BC ; =ov00_02318D9C
	mov r0, r6
	add r2, r5, #0x2c
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x2f
	bl strlen
	mov r3, r0
	ldr r1, _022DD0C0 ; =ov00_02318DA4
	mov r0, r6
	add r2, r5, #0x2f
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x34
	bl strlen
	mov r3, r0
	ldr r1, _022DD0C4 ; =ov00_02318DAC
	mov r0, r6
	add r2, r5, #0x34
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x7e
	bl wcslen
	mov r3, r0
	ldr r1, _022DD0C8 ; =ov00_02318DB4
	mov r0, r6
	add r2, r5, #0x7e
	mov r3, r3, lsl #1
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	cmp r4, #1
	bne _022DD034
	add r0, r5, #0x4e
	bl strlen
	mov r3, r0
	ldr r1, _022DD0CC ; =ov00_02318DBC
	mov r0, r6
	add r2, r5, #0x4e
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
_022DD034:
	ldr r2, _022DD0D0 ; =ov00_02318DC4
	mov ip, #1
	add r0, sp, #4
	mov r1, #0x21
	mov r3, #3
	str ip, [sp]
	bl OS_SNPrintf
	ldr r1, _022DD0D4 ; =ov00_02318DDC
	add r2, sp, #4
	mov r0, r6
	bl Dwc_Http_Add_HeaderItem
	cmp r0, #0
	addne sp, sp, #0x28
	movne r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r1, _022DD0D8 ; =ov00_02318DE8
	mov r0, r6
	add r2, r5, #0x15
	bl Dwc_Http_Add_HeaderItem
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	add sp, sp, #0x28
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022DD094: .word ov00_02318D48
_022DD098: .word ov00_02318D54
_022DD09C: .word ov00_02318D5C
_022DD0A0: .word ov00_02318D64
_022DD0A4: .word ov00_02318D6C
_022DD0A8: .word ov00_02318D74
_022DD0AC: .word ov00_02318D7C
_022DD0B0: .word ov00_02318D84
_022DD0B4: .word ov00_02318D8C
_022DD0B8: .word ov00_02318D94
_022DD0BC: .word ov00_02318D9C
_022DD0C0: .word ov00_02318DA4
_022DD0C4: .word ov00_02318DAC
_022DD0C8: .word ov00_02318DB4
_022DD0CC: .word ov00_02318DBC
_022DD0D0: .word ov00_02318DC4
_022DD0D4: .word ov00_02318DDC
_022DD0D8: .word ov00_02318DE8
	arm_func_end Dwc_Auth_SetCalInfoToHttp

	arm_func_start Dwc_Http_Create
Dwc_Http_Create: ; 0x022DD0DC
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r1
	ldr r2, _022DD1E4 ; =0x00001C14
	mov r6, r0
	ldr r4, [r5, #0xc]
	mov r1, #0
	bl MI_CpuFill8
	add r1, r6, #4
	add r0, r6, #0x1000
	mvn r2, #0
	str r2, [r0, #0xa30]
	mov lr, r5
	str r2, [r0, #0xa34]
	add ip, r1, #0x1000
	ldmia lr!, {r0, r1, r2, r3}
	stmia ip!, {r0, r1, r2, r3}
	ldmia lr, {r0, r1, r2}
	stmia ip, {r0, r1, r2}
	ldr r0, _022DD1E8 ; =ov00_02318E28
	ldr r1, _022DD1EC ; =0x00000B68
	blx r4
	add r1, r6, #0x1000
	str r0, [r1, #0x9cc]
	cmp r0, #0
	moveq r0, #1
	streq r0, [r1, #0x20]
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, _022DD1F0 ; =ov00_02318E40
	ldr r1, _022DD1F4 ; =0x000005EA
	blx r4
	add r2, r6, #0x1000
	str r0, [r2, #0x9d0]
	cmp r0, #0
	moveq r0, #1
	streq r0, [r2, #0x20]
	ldmeqia sp!, {r4, r5, r6, pc}
	add r1, r6, #0x208
	ldr r2, [r2, #0xc]
	mov r0, r6
	add r1, r1, #0x1800
	bl Dwci_Http_AllocBuffer
	cmp r0, #0
	bne _022DD198
	add r1, r6, #0x1000
	mov r0, #1
	str r0, [r1, #0x20]
	ldmia sp!, {r4, r5, r6, pc}
_022DD198:
	ldr r1, [r5]
	mov r0, r6
	bl Dwci_Http_SetHostinfo
	cmp r0, #0
	bne _022DD1BC
	add r1, r6, #0x1000
	mov r0, #1
	str r0, [r1, #0x20]
	ldmia sp!, {r4, r5, r6, pc}
_022DD1BC:
	mov r0, r6
	bl Dwci_Http_WriteBasicHeader
	add r1, r6, #0x1000
	str r0, [r1, #0x20]
	cmp r0, #0
	moveq r0, #0xff
	streqb r0, [r1]
	add r0, r6, #0x1000
	ldr r0, [r0, #0x20]
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022DD1E4: .word 0x00001C14
_022DD1E8: .word ov00_02318E28
_022DD1EC: .word 0x00000B68
_022DD1F0: .word ov00_02318E40
_022DD1F4: .word 0x000005EA
	arm_func_end Dwc_Http_Create

	arm_func_start Dwc_Http_FinishHeader
Dwc_Http_FinishHeader: ; 0x022DD1F8
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _022DD27C ; =ov00_02318E58
	ldr r2, _022DD280 ; =ov00_02318E64
	mov r4, r0
	bl Dwc_Http_Add_HeaderItem
	cmp r0, #0
	addne sp, sp, #8
	movne r0, #1
	ldmneia sp!, {r4, pc}
	add r0, r4, #0x1000
	ldr r0, [r0, #0x9f8]
	ldr r1, _022DD284 ; =ov00_02318E6C
	bl strstr
	add r0, r0, #4
	bl strlen
	movs r3, r0
	beq _022DD270
	ldr r2, _022DD288 ; =ov00_02318E74
	add r0, sp, #0
	mov r1, #7
	bl OS_SNPrintf
	ldr r1, _022DD28C ; =ov00_02318E78
	add r2, sp, #0
	mov r0, r4
	bl Dwc_Http_Add_HeaderItem
	cmp r0, #0
	addne sp, sp, #8
	movne r0, #1
	ldmneia sp!, {r4, pc}
_022DD270:
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DD27C: .word ov00_02318E58
_022DD280: .word ov00_02318E64
_022DD284: .word ov00_02318E6C
_022DD288: .word ov00_02318E74
_022DD28C: .word ov00_02318E78
	arm_func_end Dwc_Http_FinishHeader

	arm_func_start Dwc_Http_StartThread
Dwc_Http_StartThread: ; 0x022DD290
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r5, r0
	add r0, r5, #0x3f8
	add r2, r5, #0x1000
	mov r3, #0
	add r0, r0, #0x1800
	mov r4, r1
	str r3, [r2, #0xc10]
	bl OS_InitMutex
	add r0, r5, #0x218
	add r0, r0, #0x1800
	bl OS_InitMutex
	add r0, r5, #0x1000
	ldr r0, [r0, #0x18]
	cmp r0, #1
	ldreq r0, _022DD344 ; =ov00_02326CD4
	moveq r1, #1
	ldrne r0, _022DD344 ; =ov00_02326CD4
	movne r1, #0
	str r1, [r0]
	add r0, r5, #0x1000
	ldr r0, [r0, #0xba4]
	cmp r0, #0
	beq _022DD30C
	add r0, r5, #0x338
	add r0, r0, #0x1800
	bl OS_IsThreadTerminated
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, r4, r5, pc}
_022DD30C:
	add r0, r5, #0x338
	mov r1, #0x1000
	str r1, [sp]
	ldr r1, _022DD348 ; =Dwci_Http_Thread
	mov r2, r5
	add r0, r0, #0x1800
	add r3, r5, #0x1000
	str r4, [sp, #4]
	bl OS_CreateThread
	add r0, r5, #0x338
	add r0, r0, #0x1800
	bl OS_WakeupThreadDirect
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DD344: .word ov00_02326CD4
_022DD348: .word Dwci_Http_Thread
	arm_func_end Dwc_Http_StartThread

	arm_func_start Dwc_Http_Abort
Dwc_Http_Abort: ; 0x022DD34C
	stmdb sp!, {r4, lr}
	mov r4, r0
	add r0, r4, #0x1000
	ldrb r0, [r0]
	cmp r0, #0xff
	ldmneia sp!, {r4, pc}
	add r0, r4, #0x3f8
	add r0, r0, #0x1800
	bl OS_LockMutex
	add r0, r4, #0x3f8
	add r1, r4, #0x1000
	mov r2, #1
	add r0, r0, #0x1800
	str r2, [r1, #0xc10]
	bl OS_UnlockMutex
	add r0, r4, #0x1000
	ldr r0, [r0, #0xba4]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	add r0, r4, #0x338
	add r0, r0, #0x1800
	bl OS_JoinThread
	ldmia sp!, {r4, pc}
	arm_func_end Dwc_Http_Abort

	arm_func_start Dwci_Http_Yield
Dwci_Http_Yield: ; 0x022DD3A8
	stmdb sp!, {r4, lr}
	mov r4, r0
	add r0, r4, #0x1000
	ldr r0, [r0, #0x130]
	cmp r0, #1
	bne _022DD3DC
	add r0, r4, #0x1d4
	add r0, r0, #0x1800
	bl OS_GetLowEntropyData
	add r0, r4, #0x1d4
	add r0, r0, #0x1800
	mov r1, #0x20
	bl Cps_SslAddRandomSeed
_022DD3DC:
	add r0, r4, #0x3f8
	add r0, r0, #0x1800
	bl OS_LockMutex
	add r0, r4, #0x1000
	ldr r0, [r0, #0xc10]
	cmp r0, #1
	add r0, r4, #0x3f8
	add r0, r0, #0x1800
	bne _022DD40C
	bl OS_UnlockMutex
	mov r0, #0
	ldmia sp!, {r4, pc}
_022DD40C:
	bl OS_UnlockMutex
	mov r0, #0xa
	bl OS_Sleep
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end Dwci_Http_Yield

	arm_func_start Dwci_Http_InitCpsSocket
Dwci_Http_InitCpsSocket: ; 0x022DD420
	stmdb sp!, {r4, lr}
	mov r4, r0
	add r0, r4, #0x138
	add r0, r0, #0x1000
	mov r1, #0
	mov r2, #0x64
	bl MI_CpuFill8
	ldr r0, _022DD470 ; =0x00000B68
	add r1, r4, #0x1000
	str r0, [r1, #0x174]
	ldr r3, [r1, #0x9cc]
	add r0, r4, #0x138
	ldr r2, _022DD474 ; =0x000005EA
	str r3, [r1, #0x178]
	str r2, [r1, #0x180]
	ldr r2, [r1, #0x9d0]
	add r0, r0, #0x1000
	str r2, [r1, #0x184]
	bl CPS_SocRegister
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DD470: .word 0x00000B68
_022DD474: .word 0x000005EA
	arm_func_end Dwci_Http_InitCpsSocket

	arm_func_start Dwci_Http_Resolve
Dwci_Http_Resolve: ; 0x022DD478
	ldr ip, _022DD488 ; =CPS_Resolve
	add r0, r0, #0x1000
	ldr r0, [r0, #0x124]
	bx ip
	.align 2, 0
_022DD488: .word CPS_Resolve
	arm_func_end Dwci_Http_Resolve

	arm_func_start Dwci_Http_CheckHeaderReceived
Dwci_Http_CheckHeaderReceived: ; 0x022DD48C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r5, r0
	add r0, r5, #0x1000
	ldr r6, [r0, #0xa08]
	add r2, r5, #0x208
	ldr r1, _022DD568 ; =ov00_02318E6C
	mov r0, r6
	add r4, r2, #0x1800
	bl strstr
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r1, _022DD568 ; =ov00_02318E6C
	mov r0, r6
	bl strstr
	add r1, r5, #0x218
	add r6, r0, #4
	add r0, r1, #0x1800
	bl OS_LockMutex
	ldr r0, [r4, #4]
	add r1, r5, #0x218
	sub r2, r0, r6
	add r0, r5, #0x1000
	str r2, [r0, #0xa34]
	add r0, r1, #0x1800
	bl OS_UnlockMutex
	ldr r0, [r4]
	ldr r1, _022DD56C ; =ov00_02318E88
	bl strstr
	movs r8, r0
	moveq r0, #1
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r0, _022DD56C ; =ov00_02318E88
	bl strlen
	mov r7, r0
	ldr r1, _022DD570 ; =ov00_02318E9C
	add r0, r8, r7
	bl strstr
	mov r6, r0
	add r0, r5, #0x218
	ldrsb r4, [r6]
	mov r1, #0
	add r0, r0, #0x1800
	strb r1, [r6]
	bl OS_LockMutex
	add r0, r8, r7
	bl atoi
	add r1, r5, #0x1000
	add r2, r5, #0x218
	str r0, [r1, #0xa30]
	add r0, r2, #0x1800
	bl OS_UnlockMutex
	strb r4, [r6]
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022DD568: .word ov00_02318E6C
_022DD56C: .word ov00_02318E88
_022DD570: .word ov00_02318E9C
	arm_func_end Dwci_Http_CheckHeaderReceived

	arm_func_start Dwci_Http_Thread
Dwci_Http_Thread: ; 0x022DD574
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	mov sl, r0
	add r0, sl, #0x1000
	ldr r8, [r0, #0x1c]
	add r0, sl, #0x138
	add r1, sl, #0x19c
	add r2, sl, #0x208
	add r4, r0, #0x1000
	cmp r8, #0
	mov r0, sl
	add r5, r1, #0x1000
	add r7, r2, #0x1800
	mov fp, #0
	ldrle r8, _022DD87C ; =0x0000EA60
	bl Dwci_Http_InitCpsSocket
	mov r0, sl
	bl Dwci_Http_Resolve
	movs r6, r0
	add r0, sl, #0x1000
	moveq r1, #2
	streq r1, [r0, #0x20]
	addeq sp, sp, #0x14
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	str r6, [r0, #0x12c]
	bl CPS_SocUse
	add r0, sl, #0x1000
	ldr r0, [r0, #0x130]
	cmp r0, #1
	bne _022DD628
	mov r0, r5
	mov r1, #0
	mov r2, #0x830
	bl MI_CpuFill8
	ldr r1, _022DD880 ; =Dwci_Http_CpsCallback
	add r0, sl, #0x1000
	str r1, [r5, #0x810]
	ldr r1, [r0, #0x124]
	ldr r0, _022DD884 ; =ov00_02318DF8
	str r1, [r5, #0x800]
	mov r1, #0xc
	str r5, [r4, #0xc]
	bl Cps_SetRootCa
	mov r0, #1
	bl CPS_SetSsl
_022DD628:
	add r0, sl, #0x1100
	ldrh r1, [r0, #0x34]
	mov r2, r6
	mov r0, #0
	bl CPS_SocBind
	bl CPS_TcpConnect
	cmp r0, #0
	add r0, sl, #0x1000
	beq _022DD664
	mov r1, #3
	str r1, [r0, #0x20]
	bl CPS_SocRelease
	bl CPS_SocUnRegister
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DD664:
	ldr r4, [r0, #0x9f8]
	mov r0, r4
	bl strlen
	mov r1, r0
	mov r0, r4
	bl CPS_SocWrite
	str r0, [sp, #0x10]
	cmp r0, #0
	bgt _022DD698
	add r0, sl, #0x1000
	mov r1, #5
	str r1, [r0, #0x20]
	b _022DD864
_022DD698:
	bl CPS_SocFlush
	mov r0, sl
	bl Dwci_Http_Yield
	cmp r0, #0
	bne _022DD6BC
	add r0, sl, #0x1000
	mov r1, #7
	str r1, [r0, #0x20]
	b _022DD864
_022DD6BC:
	ldr r0, [r7]
	str r0, [r7, #4]
	ldr r1, [r7]
	ldr r0, [r7, #0xc]
	add r0, r1, r0
	str r0, [r7, #8]
	bl OS_GetTick
	str r0, [sp, #8]
	add r0, sl, #0x234
	str r1, [sp, #4]
	add r5, sl, #0x218
	add r6, r0, #0x1800
	add r4, sl, #0x1000
_022DD6F0:
	ldr r0, _022DD888 ; =CPSMyIp
	ldr r0, [r0]
	cmp r0, #0
	bne _022DD710
	add r0, sl, #0x1000
	mov r1, #5
	str r1, [r0, #0x20]
	b _022DD864
_022DD710:
	bl CPS_SocGetLength
	str r0, [sp, #0x10]
	cmp r0, #0
	blt _022DD840
	ble _022DD7C4
	bl OS_GetTick
	str r0, [sp, #8]
	add r0, sp, #0x10
	str r1, [sp, #4]
	bl CPS_SocRead
	cmp r0, #0
	beq _022DD840
	ldmib r7, {r1, r2}
	sub r2, r2, #1
	ldr sb, [sp, #0x10]
	sub r2, r2, r1
	cmp sb, r2
	movge sb, r2
	mov r2, sb
	bl MI_CpuCopy8
	ldr r0, [r7, #4]
	cmp fp, #1
	add r1, r0, sb
	str r1, [r7, #4]
	mov r0, #0
	strb r0, [r1]
	bne _022DD79C
	add r0, r5, #0x1800
	bl OS_LockMutex
	ldr r1, [r6]
	add r0, r5, #0x1800
	add r1, r1, sb
	str r1, [r6]
	bl OS_UnlockMutex
	b _022DD7A8
_022DD79C:
	mov r0, sl
	bl Dwci_Http_CheckHeaderReceived
	mov fp, r0
_022DD7A8:
	ldr r0, [sp, #0x10]
	cmp r0, sb
	bls _022DD7BC
	bl CPS_SocConsume
	b _022DD840
_022DD7BC:
	mov r0, sb
	bl CPS_SocConsume
_022DD7C4:
	ldr r1, [r4, #0xa30]
	cmp r1, #0
	ldrge r0, [r4, #0xa34]
	cmpge r0, r1
	bge _022DD840
	bl OS_GetTick
	ldr r2, [sp, #8]
	mov r3, #0
	subs r2, r0, r2
	ldr r0, [sp, #4]
	sbc r0, r1, r0
	mov r1, r0, lsl #6
	orr r1, r1, r2, lsr #26
	mov r0, r2, lsl #6
	ldr r2, _022DD88C ; =0x000082EA
	bl _ll_udiv
	cmp r1, r8, asr #31
	cmpeq r0, r8
	bls _022DD820
	add r0, sl, #0x1000
	mov r1, #6
	str r1, [r0, #0x20]
	b _022DD864
_022DD820:
	mov r0, sl
	bl Dwci_Http_Yield
	cmp r0, #0
	bne _022DD6F0
	add r0, sl, #0x1000
	mov r1, #7
	str r1, [r0, #0x20]
	b _022DD864
_022DD840:
	bl CPS_TcpShutdown
	bl CPS_TcpClose
	bl CPS_SocRelease
	bl CPS_SocUnRegister
	add r0, sl, #0x1000
	mov r1, #8
	str r1, [r0, #0x20]
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DD864:
	bl CPS_TcpShutdown
	bl CPS_TcpClose
	bl CPS_SocRelease
	bl CPS_SocUnRegister
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022DD87C: .word 0x0000EA60
_022DD880: .word Dwci_Http_CpsCallback
_022DD884: .word ov00_02318DF8
_022DD888: .word CPSMyIp
_022DD88C: .word 0x000082EA
	arm_func_end Dwci_Http_Thread

	arm_func_start Dwc_Http_Destroy
Dwc_Http_Destroy: ; 0x022DD890
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	add r1, r5, #0x1000
	ldr r4, [r1, #0x14]
	ldmeqia sp!, {r3, r4, r5, pc}
	add r1, r5, #0x238
	add r1, r1, #0x1800
	mov r2, #0x20
	bl Dwc_Http_Disconnect
	add r1, r5, #0x208
	mov r0, r5
	add r1, r1, #0x1800
	bl Dwci_Http_FreeBuffer
	add r1, r5, #0x1f8
	mov r0, r5
	add r1, r1, #0x1800
	bl Dwci_Http_FreeBuffer
	add r0, r5, #0x1000
	ldr r1, [r0, #0x9cc]
	cmp r1, #0
	beq _022DD8FC
	ldr r0, _022DD938 ; =ov00_02318EA0
	mov r2, #0
	blx r4
	add r0, r5, #0x1000
	mov r1, #0
	str r1, [r0, #0x9cc]
_022DD8FC:
	add r0, r5, #0x1000
	ldr r1, [r0, #0x9d0]
	cmp r1, #0
	beq _022DD924
	ldr r0, _022DD93C ; =ov00_02318EB8
	mov r2, #0
	blx r4
	add r0, r5, #0x1000
	mov r1, #0
	str r1, [r0, #0x9d0]
_022DD924:
	ldr r2, _022DD940 ; =0x00001C14
	mov r0, r5
	mov r1, #0
	bl MI_CpuFill8
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DD938: .word ov00_02318EA0
_022DD93C: .word ov00_02318EB8
_022DD940: .word 0x00001C14
	arm_func_end Dwc_Http_Destroy

	arm_func_start Dwci_Http_WriteBasicHeader
Dwci_Http_WriteBasicHeader: ; 0x022DD944
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #4
	mov r7, r0
	add r0, r7, #0x1000
	ldr r1, [r0, #8]
	add r0, r7, #0x1f8
	cmp r1, #0
	ldreq r6, _022DD9FC ; =ov00_02318ED0
	add r5, r0, #0x1800
	add r0, r7, #0x1000
	ldrne r6, _022DDA00 ; =ov00_02318F24
	ldr r0, [r0, #0x124]
	bl strlen
	mov r4, r0
	mov r0, r6
	bl strlen
	add r1, r7, #0x1000
	mov r8, r0
	ldr r0, [r1, #0x128]
	bl strlen
	sub r1, r8, #4
	add r0, r1, r0
	add r2, r4, r0
	add r0, r7, #0x1f8
	add r1, r0, #0x1800
	add r2, r2, #0x400
	mov r0, r7
	bl Dwci_Http_AllocBuffer
	cmp r0, #1
	addne sp, sp, #4
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	add r3, r7, #0x1000
	ldr r0, [r3, #0x124]
	mov r2, r6
	str r0, [sp]
	ldr r0, [r5, #4]
	ldr r1, [r5, #0xc]
	ldr r3, [r3, #0x128]
	bl OS_SNPrintf
	ldr r1, [r5, #4]
	add r0, r1, r0
	str r0, [r5, #4]
	mov r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022DD9FC: .word ov00_02318ED0
_022DDA00: .word ov00_02318F24
	arm_func_end Dwci_Http_WriteBasicHeader

	arm_func_start Dwc_Http_Add_HeaderItem
Dwc_Http_Add_HeaderItem: ; 0x022DDA04
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r8, r0
	mov r6, r2
	add r2, r8, #0x1f8
	mov r0, r6
	mov r7, r1
	add r5, r2, #0x1800
	bl strlen
	mov r4, r0
	ldr r0, _022DDAD8 ; =ov00_02318F44
	bl strlen
	mov sb, r0
	mov r0, r7
	bl strlen
	sub r1, sb, #4
	add r0, r1, r0
	add r4, r4, r0
	ldmib r5, {r1, r2}
	add r0, r4, #1
	sub r1, r2, r1
	cmp r0, r1
	ble _022DDA7C
	sub r2, r4, r1
	mov r0, r8
	mov r1, r5
	add r2, r2, #1
	bl Dwci_Http_ReallocBuffer
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022DDA7C:
	ldr r0, [r5]
	ldr r1, _022DDADC ; =ov00_02318E6C
	bl strstr
	add sb, r0, #2
	ldrsb r8, [r0, #2]
	mov r0, sb
	bl strlen
	add r2, r0, #1
	add r0, sb, r4
	mov r1, sb
	bl memmove
	ldr r2, _022DDAD8 ; =ov00_02318F44
	str r6, [sp]
	mov r3, r7
	mov r0, sb
	add r1, r4, #1
	bl OS_SNPrintf
	strb r8, [sb, r0]
	ldr r1, [r5, #4]
	mov r0, #0
	add r1, r1, r4
	str r1, [r5, #4]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022DDAD8: .word ov00_02318F44
_022DDADC: .word ov00_02318E6C
	arm_func_end Dwc_Http_Add_HeaderItem

	arm_func_start Dwc_Http_Add_PostBase64Item
Dwc_Http_Add_PostBase64Item: ; 0x022DDAE0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	add r0, sl, #0x1000
	ldr r4, [r0, #0x9f4]
	add r0, sl, #0x1f8
	cmp r4, #0
	ldreq r7, _022DDBE4 ; =ov00_02318F50
	mov r8, r2
	add r4, sl, #0x1000
	add r6, r0, #0x1800
	ldr r0, [r4, #0x9f4]
	mov fp, r3
	add r5, r0, #1
	mov r2, #0
	mov sb, r1
	ldrne r7, _022DDBE8 ; =ov00_02318F54
	mov r0, r8
	mov r1, fp
	mov r3, r2
	str r5, [r4, #0x9f4]
	bl DWC_Auth_Base64Encode
	mov r5, r0
	mov r0, r7
	bl strlen
	mov r4, r0
	mov r0, sb
	bl strlen
	sub r1, r4, #2
	add r2, r1, r0
	ldmib r6, {r0, r1}
	add r2, r5, r2
	sub r1, r1, r0
	cmp r2, r1
	ble _022DDB90
	sub r2, r2, r1
	mov r0, sl
	mov r1, r6
	add r2, r2, #1
	bl Dwci_Http_ReallocBuffer
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldmib r6, {r0, r1}
	sub r1, r1, r0
_022DDB90:
	mov r2, r7
	mov r3, sb
	bl OS_SNPrintf
	ldr r2, [r6, #4]
	mov r1, fp
	add r2, r2, r0
	str r2, [r6, #4]
	ldr r0, [r6, #8]
	sub r3, r0, r2
	mov r0, r8
	sub r3, r3, #1
	bl DWC_Auth_Base64Encode
	cmp r0, #0
	movlt r0, #1
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r6, #4]
	mov r0, #0
	add r1, r1, r5
	str r1, [r6, #4]
	strb r0, [r1]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022DDBE4: .word ov00_02318F50
_022DDBE8: .word ov00_02318F54
	arm_func_end Dwc_Http_Add_PostBase64Item

	arm_func_start Dwc_Http_Add_Body
Dwc_Http_Add_Body: ; 0x022DDBEC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	add r1, r7, #0x1f8
	mov r0, r6
	add r5, r1, #0x1800
	bl strlen
	mov r4, r0
	ldmib r5, {r0, r1}
	sub r1, r1, r0
	cmp r4, r1
	ble _022DDC44
	sub r2, r4, r1
	mov r0, r7
	mov r1, r5
	add r2, r2, #1
	bl Dwci_Http_ReallocBuffer
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldmib r5, {r0, r1}
	sub r1, r1, r0
_022DDC44:
	ldr r2, _022DDC70 ; =ov00_02318F5C
	mov r3, r6
	bl OS_SNPrintf
	cmp r0, r4
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r5, #4]
	add r0, r1, r0
	str r0, [r5, #4]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022DDC70: .word ov00_02318F5C
	arm_func_end Dwc_Http_Add_Body

	arm_func_start Dwci_Http_CpsCallback
Dwci_Http_CpsCallback: ; 0x022DDC74
	tst r0, #0x8000
	bicne r0, r0, #0x8000
	bx lr
	arm_func_end Dwci_Http_CpsCallback

	arm_func_start Dwci_Http_AllocBuffer
Dwci_Http_AllocBuffer: ; 0x022DDC80
	stmdb sp!, {r3, r4, r5, lr}
	movs r4, r2
	add r0, r0, #0x1000
	ldr r2, [r0, #0x10]
	mov r5, r1
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, _022DDCD4 ; =ov00_02318F60
	mov r1, r4
	blx r2
	str r0, [r5]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	str r0, [r5, #4]
	str r4, [r5, #0xc]
	ldr r0, [r5]
	add r0, r0, r4
	str r0, [r5, #8]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DDCD4: .word ov00_02318F60
	arm_func_end Dwci_Http_AllocBuffer

	arm_func_start Dwci_Http_FreeBuffer
Dwci_Http_FreeBuffer: ; 0x022DDCD8
	stmdb sp!, {r4, lr}
	mov r4, r1
	ldr r1, [r4]
	add r0, r0, #0x1000
	cmp r1, #0
	ldr r3, [r0, #0x14]
	beq _022DDD00
	ldr r0, _022DDD14 ; =ov00_02318F74
	mov r2, #0
	blx r3
_022DDD00:
	mov r0, r4
	mov r1, #0
	mov r2, #0x10
	bl MI_CpuFill8
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DDD14: .word ov00_02318F74
	arm_func_end Dwci_Http_FreeBuffer

	arm_func_start Dwci_Http_ReallocBuffer
Dwci_Http_ReallocBuffer: ; 0x022DDD18
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	add r0, r0, #0x1000
	ldr r7, [r0, #0x14]
	mov r5, r2
	mov r6, r1
	cmp r5, #0
	ldr r2, [r0, #0x10]
	movle r0, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r6, #0xc]
	ldr r0, _022DDDB8 ; =ov00_02318F88
	add r1, r1, r5
	blx r2
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r6]
	ldr r2, [r6, #0xc]
	mov r1, r4
	bl MI_CpuCopy8
	ldr r1, [r6]
	ldr r0, _022DDDBC ; =ov00_02318F74
	mov r2, #0
	blx r7
	cmp r4, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldmia r6, {r0, r1}
	sub r0, r4, r0
	add r0, r1, r0
	str r0, [r6, #4]
	ldr r1, [r6, #0xc]
	mov r0, #1
	add r1, r1, r5
	str r1, [r6, #0xc]
	str r4, [r6]
	ldr r1, [r6, #0xc]
	add r1, r4, r1
	str r1, [r6, #8]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022DDDB8: .word ov00_02318F88
_022DDDBC: .word ov00_02318F74
	arm_func_end Dwci_Http_ReallocBuffer

	arm_func_start Dwci_Http_SetHostinfo
Dwci_Http_SetHostinfo: ; 0x022DDDC0
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	mov r5, r0
	mov r0, r6
	mov r4, #0
	bl strlen
	cmp r0, #0x100
	movhs r0, r4
	ldmhsia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x24
	mov r1, r6
	add r0, r0, #0x1000
	mov r2, #0x100
	bl strncpy
	mov r0, r6
	bl strlen
	add r1, r5, #0x24
	mov r6, r0
	add r0, r1, #0x1000
	bl strlen
	cmp r6, r0
	movne r0, r4
	ldmneia sp!, {r4, r5, r6, pc}
	add r0, r5, #0x24
	ldr r1, _022DDF04 ; =ov00_02318F98
	add r0, r0, #0x1000
	bl strstr
	cmp r0, #0
	beq _022DDE5C
	add r0, r5, #0x2b
	add r1, r0, #0x1000
	add r0, r5, #0x1000
	str r1, [r0, #0x124]
	mov r1, r4
	str r1, [r0, #0x130]
	add r0, r5, #0x1100
	mov r1, #0x50
	strh r1, [r0, #0x34]
	b _022DDE98
_022DDE5C:
	add r0, r5, #0x24
	ldr r1, _022DDF08 ; =ov00_02318FA0
	add r0, r0, #0x1000
	bl strstr
	cmp r0, #0
	moveq r0, r4
	ldmeqia sp!, {r4, r5, r6, pc}
	add r2, r0, #8
	add r0, r5, #0x1000
	mov r1, #1
	str r2, [r0, #0x124]
	str r1, [r0, #0x130]
	rsb r1, r1, #0x1bc
	add r0, r5, #0x1100
	strh r1, [r0, #0x34]
_022DDE98:
	add r0, r5, #0x1000
	ldr r0, [r0, #0x124]
	ldr r1, _022DDF0C ; =ov00_02318FAC
	bl strstr
	cmp r0, #0
	movne r1, #0
	strneb r1, [r0]
	addne r4, r0, #1
	add r0, r5, #0x1000
	ldr r0, [r0, #0x124]
	ldr r1, _022DDF10 ; =ov00_02318FB0
	bl strstr
	cmp r0, #0
	mov r1, #0
	addeq r0, r5, #0x1000
	strneb r1, [r0]
	addne r1, r0, #1
	addne r0, r5, #0x1000
	str r1, [r0, #0x128]
	cmp r4, #0
	beq _022DDEFC
	mov r0, r4
	bl atoi
	add r1, r5, #0x1100
	strh r0, [r1, #0x34]
_022DDEFC:
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022DDF04: .word ov00_02318F98
_022DDF08: .word ov00_02318FA0
_022DDF0C: .word ov00_02318FAC
_022DDF10: .word ov00_02318FB0
	arm_func_end Dwci_Http_SetHostinfo

	arm_func_start Dwc_Http_AddResult
Dwc_Http_AddResult: ; 0x022DDF14
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r1
	add r0, r0, #0x1000
	ldmib r8, {r1, r4}
	cmp r4, r1
	ldr r4, [r0, #0x10]
	ldr r5, [r0, #0x14]
	mov r7, r2
	mov r6, r3
	movgt r0, #0
	ldmgtia sp!, {r4, r5, r6, r7, r8, pc}
	mov r0, r7
	bl strlen
	mov r1, r0
	ldr r0, _022DE058 ; =ov00_02318FB4
	add r1, r1, #1
	blx r4
	ldr r2, [r8]
	ldr r1, [r8, #8]
	str r0, [r2, r1, lsl #3]
	ldr r1, [r8, #8]
	ldr r2, [r8]
	ldr r0, [r2, r1, lsl #3]
	cmp r0, #0
	beq _022DDFF0
	mov r0, r6
	bl strlen
	mov r1, r0
	ldr r0, _022DE05C ; =ov00_02318FD4
	add r1, r1, #1
	blx r4
	ldr r2, [r8]
	ldr r1, [r8, #8]
	add r1, r2, r1, lsl #3
	str r0, [r1, #4]
	ldr r1, [r8, #8]
	ldr r2, [r8]
	add r0, r2, r1, lsl #3
	ldr r0, [r0, #4]
	cmp r0, #0
	beq _022DDFF0
	ldr r0, [r2, r1, lsl #3]
	mov r1, r7
	bl strcpy
	ldr r2, [r8]
	ldr r0, [r8, #8]
	mov r1, r6
	add r0, r2, r0, lsl #3
	ldr r0, [r0, #4]
	bl strcpy
	ldr r1, [r8, #8]
	mov r0, #1
	add r1, r1, #1
	str r1, [r8, #8]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022DDFF0:
	ldr r1, [r2, r1, lsl #3]
	cmp r1, #0
	beq _022DE018
	ldr r0, _022DE060 ; =ov00_02318FF4
	mov r2, #0
	blx r5
	ldr r1, [r8]
	ldr r0, [r8, #8]
	mov r2, #0
	str r2, [r1, r0, lsl #3]
_022DE018:
	ldr r1, [r8]
	ldr r0, [r8, #8]
	add r0, r1, r0, lsl #3
	ldr r1, [r0, #4]
	cmp r1, #0
	beq _022DE050
	ldr r0, _022DE064 ; =ov00_02319010
	mov r2, #0
	blx r5
	ldr r1, [r8]
	ldr r0, [r8, #8]
	mov r2, #0
	add r0, r1, r0, lsl #3
	str r2, [r0, #4]
_022DE050:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022DE058: .word ov00_02318FB4
_022DE05C: .word ov00_02318FD4
_022DE060: .word ov00_02318FF4
_022DE064: .word ov00_02319010
	arm_func_end Dwc_Http_AddResult

	arm_func_start Dwc_Http_ParseResult
Dwc_Http_ParseResult: ; 0x022DE068
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x10
	mov r4, r0
	add r0, r4, #0x238
	mov r6, r1
	add r0, r0, #0x1800
	mov r3, #0x20
	mov r1, #0
	mov r2, #0x100
	str r0, [sp, #4]
	str r3, [sp, #8]
	str r1, [sp, #0xc]
	bl MI_CpuFill8
	add r0, r4, #0x1000
	ldr r5, [r0, #0xa08]
	ldr r1, _022DE2E8 ; =ov00_02318E6C
	mov r0, r5
	bl strstr
	str r0, [sp]
	cmp r0, #0
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, r0, #4
	bl strlen
	ldr r1, [sp]
	add r1, r1, #4
	add fp, r1, r0
	ldr r1, _022DE2EC ; =ov00_0231902C
	mov r0, r5
	bl strstr
	movs r7, r0
	addeq sp, sp, #0x10
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrsb sb, [r7, #4]
	ldr r2, _022DE2F0 ; =ov00_02319030
	mov r5, #0
	add r1, sp, #4
	mov r0, r4
	add r3, r7, #1
	strb r5, [r7, #4]
	bl Dwc_Http_AddResult
	cmp r0, #1
	addne sp, sp, #0x10
	strb sb, [r7, #4]
	movne r0, r5
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r6, #1
	beq _022DE148
	ldr r1, _022DE2F4 ; =ov00_0231903C
	add r0, r7, #1
	mov r2, #3
	bl strncmp
	cmp r0, #0
	beq _022DE154
_022DE148:
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DE154:
	ldr r1, _022DE2F8 ; =ov00_02318E9C
	add r0, r7, #5
	bl strstr
	cmp r0, #0
	addeq sp, sp, #0x10
	moveq r0, r5
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add sb, r0, #2
	b _022DE208
_022DE178:
	ldr r1, _022DE2FC ; =ov00_02319040
	mov r0, sb
	bl strstr
	movs r6, r0
	beq _022DE21C
	ldrsb r7, [r6]
	mov r1, #0
	add sl, r6, #2
	strb r1, [r6]
	ldr r1, _022DE2F8 ; =ov00_02318E9C
	mov r0, sl
	bl strstr
	movs r5, r0
	streqb r7, [r6]
	beq _022DE21C
	ldrsb r8, [r5]
	mov r1, #0
	mov r2, sb
	strb r1, [r5]
	mov r0, r4
	add r1, sp, #4
	mov r3, sl
	bl Dwc_Http_AddResult
	cmp r0, #1
	beq _022DE1F0
	strb r7, [r6]
	add sp, sp, #0x10
	strb r8, [r5]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DE1F0:
	mov r0, sl
	bl strlen
	strb r7, [r6]
	add r0, sl, r0
	strb r8, [r5]
	add sb, r0, #2
_022DE208:
	ldrsb r0, [sb]
	cmp r0, #0xd
	ldrnesb r0, [sb, #1]
	cmpne r0, #0xa
	bne _022DE178
_022DE21C:
	ldr r0, [sp]
	add r7, r0, #4
	cmp r7, fp
	bhs _022DE2DC
_022DE22C:
	ldr r1, _022DE300 ; =ov00_02319044
	mov r0, r7
	bl strstr
	movs r5, r0
	beq _022DE2DC
	ldrsb sb, [r5]
	mov r1, #0
	add r6, r5, #1
	strb r1, [r5]
	ldr r1, _022DE304 ; =ov00_02319048
	mov r0, r6
	bl strstr
	movs sl, r0
	bne _022DE274
	ldr r1, _022DE2F8 ; =ov00_02318E9C
	mov r0, r6
	bl strstr
	mov sl, r0
_022DE274:
	cmp sl, #0
	ldrnesb r8, [sl]
	movne r0, #0
	mov r2, r7
	strneb r0, [sl]
	mov r0, r4
	add r1, sp, #4
	mov r3, r6
	bl Dwc_Http_AddResult
	cmp r0, #1
	beq _022DE2B8
	strb sb, [r5]
	cmp sl, #0
	add sp, sp, #0x10
	strneb r8, [sl]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022DE2B8:
	mov r0, r6
	bl strlen
	add r0, r6, r0
	strb sb, [r5]
	cmp sl, #0
	add r7, r0, #1
	strneb r8, [sl]
	cmp r7, fp
	blo _022DE22C
_022DE2DC:
	mov r0, #1
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022DE2E8: .word ov00_02318E6C
_022DE2EC: .word ov00_0231902C
_022DE2F0: .word ov00_02319030
_022DE2F4: .word ov00_0231903C
_022DE2F8: .word ov00_02318E9C
_022DE2FC: .word ov00_02319040
_022DE300: .word ov00_02319044
_022DE304: .word ov00_02319048
	arm_func_end Dwc_Http_ParseResult

	arm_func_start Dwc_Http_GetResult
Dwc_Http_GetResult: ; 0x022DE308
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, #0
_022DE318:
	add r0, r6, r4, lsl #3
	add r0, r0, #0x1000
	ldr r1, [r0, #0xa38]
	cmp r1, #0
	beq _022DE358
	mov r0, r5
	bl strcmp
	cmp r0, #0
	bne _022DE34C
	add r0, r6, r4, lsl #3
	add r0, r0, #0x1000
	ldr r0, [r0, #0xa3c]
	ldmia sp!, {r4, r5, r6, pc}
_022DE34C:
	add r4, r4, #1
	cmp r4, #0x20
	blt _022DE318
_022DE358:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end Dwc_Http_GetResult

	arm_func_start Dwc_Http_GetBase64DecodedResult
Dwc_Http_GetBase64DecodedResult: ; 0x022DE360
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r2
	mov r5, r3
	bl Dwc_Http_GetResult
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	bl strlen
	mov r1, r0
	mov r0, r4
	mov r2, r6
	mov r3, r5
	bl DWC_Auth_Base64Decode
	mvn r1, #0
	cmp r0, r1
	ldmeqia sp!, {r4, r5, r6, pc}
	cmp r0, r5
	ldmhsia sp!, {r4, r5, r6, pc}
	mov r1, #0
	strb r1, [r6, r0]
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end Dwc_Http_GetBase64DecodedResult

	arm_func_start Dwc_Http_GetRawResult
Dwc_Http_GetRawResult: ; 0x022DE3B4
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r2
	mov r5, r3
	bl Dwc_Http_GetResult
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	bl strlen
	cmp r0, r5
	movge r0, #0
	ldmgeia sp!, {r4, r5, r6, pc}
	mov r0, r6
	mov r1, r4
	bl strcpy
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end Dwc_Http_GetRawResult

	arm_func_start Dwc_Http_Disconnect
Dwc_Http_Disconnect: ; 0x022DE3F4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add r0, r0, #0x1000
	ldr r6, [r0, #0x14]
	mov sb, r2
	mov sl, r1
	mov r8, #0
	cmp sb, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr fp, _022DE474 ; =ov00_0231904C
	ldr r7, _022DE478 ; =ov00_02319068
	mov r5, r8
	mov r4, r8
_022DE424:
	ldr r1, [sl, r8, lsl #3]
	cmp r1, #0
	beq _022DE440
	mov r0, fp
	mov r2, #0
	blx r6
	str r5, [sl, r8, lsl #3]
_022DE440:
	add r0, sl, r8, lsl #3
	ldr r1, [r0, #4]
	cmp r1, #0
	beq _022DE464
	mov r0, r7
	mov r2, #0
	blx r6
	add r0, sl, r8, lsl #3
	str r4, [r0, #4]
_022DE464:
	add r8, r8, #1
	cmp r8, sb
	blt _022DE424
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022DE474: .word ov00_0231904C
_022DE478: .word ov00_02319068
	arm_func_end Dwc_Http_Disconnect

	arm_func_start Dwc_Netcheck_Create
Dwc_Netcheck_Create: ; 0x022DE47C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _022DE544 ; =ov00_02326CD8
	mov r5, r0
	ldr r0, [r1]
	ldr r4, [r5]
	cmp r0, #0
	movne r0, #4
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r0, _022DE548 ; =ov00_023190AC
	ldr r1, _022DE54C ; =0x000011F4
	blx r4
	ldr r1, _022DE544 ; =ov00_02326CD8
	cmp r0, #0
	str r0, [r1]
	moveq r0, #4
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r2, _022DE54C ; =0x000011F4
	mov r1, #0
	bl MI_CpuFill8
	ldr ip, _022DE544 ; =ov00_02326CD8
	ldr r1, _022DE550 ; =0xFFFE7961
	ldr r0, [ip]
	add r0, r0, #0x1000
	str r1, [r0, #4]
	ldr r3, [ip]
	ldmia r5, {r0, r1, r2}
	add r3, r3, #0x108
	add r3, r3, #0x1000
	stmia r3, {r0, r1, r2}
	ldr r0, [ip, #0x14]
	cmp r0, #0
	movne r0, #4
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r0, _022DE554 ; =ov00_023190C0
	ldr r1, _022DE558 ; =0x00001C14
	blx r4
	ldr r1, _022DE544 ; =ov00_02326CD8
	cmp r0, #0
	str r0, [r1, #0x14]
	moveq r0, #4
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, #0
	str r0, [r1, #4]
	ldr r0, [r1]
	add r0, r0, #0x1dc
	add r0, r0, #0x1000
	bl OS_InitMutex
	bl Dwci_Netcheck_StartThread
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DE544: .word ov00_02326CD8
_022DE548: .word ov00_023190AC
_022DE54C: .word 0x000011F4
_022DE550: .word 0xFFFE7961
_022DE554: .word ov00_023190C0
_022DE558: .word 0x00001C14
	arm_func_end Dwc_Netcheck_Create

	arm_func_start Dwc_Netcheck_Destroy
Dwc_Netcheck_Destroy: ; 0x022DE55C
	stmdb sp!, {r4, lr}
	ldr r0, _022DE640 ; =ov00_02326CD8
	ldr r1, [r0]
	ldr r0, [r0, #0x14]
	add r1, r1, #0x1000
	cmp r0, #0
	ldr r4, [r1, #0x10c]
	beq _022DE5A0
	bl Dwc_Http_Destroy
	ldr r1, _022DE640 ; =ov00_02326CD8
	ldr r0, _022DE644 ; =ov00_023190D0
	ldr r1, [r1, #0x14]
	mov r2, #0
	blx r4
	ldr r0, _022DE640 ; =ov00_02326CD8
	mov r1, #0
	str r1, [r0, #0x14]
_022DE5A0:
	bl DWC_Auth_Destroy
	ldr r0, _022DE640 ; =ov00_02326CD8
	ldr r0, [r0]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	add r0, r0, #0x1000
	ldr r1, [r0, #0x114]
	cmp r1, #0
	beq _022DE5E4
	ldr r0, _022DE648 ; =ov00_023190E0
	mov r2, #0
	blx r4
	ldr r0, _022DE640 ; =ov00_02326CD8
	mov r1, #0
	ldr r0, [r0]
	add r0, r0, #0x1000
	str r1, [r0, #0x114]
_022DE5E4:
	ldr r0, _022DE640 ; =ov00_02326CD8
	ldr r0, [r0]
	add r0, r0, #0x1000
	ldr r1, [r0, #0x118]
	cmp r1, #0
	beq _022DE61C
	ldr r0, _022DE64C ; =ov00_023190FC
	mov r2, #0
	blx r4
	ldr r0, _022DE640 ; =ov00_02326CD8
	mov r1, #0
	ldr r0, [r0]
	add r0, r0, #0x1000
	str r1, [r0, #0x118]
_022DE61C:
	ldr r1, _022DE640 ; =ov00_02326CD8
	ldr r0, _022DE650 ; =ov00_0231911C
	ldr r1, [r1]
	mov r2, #0
	blx r4
	ldr r0, _022DE640 ; =ov00_02326CD8
	mov r1, #0
	str r1, [r0]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DE640: .word ov00_02326CD8
_022DE644: .word ov00_023190D0
_022DE648: .word ov00_023190E0
_022DE64C: .word ov00_023190FC
_022DE650: .word ov00_0231911C
	arm_func_end Dwc_Netcheck_Destroy

	arm_func_start Dwc_Netcheck_Abort
Dwc_Netcheck_Abort: ; 0x022DE654
	stmdb sp!, {r3, lr}
	ldr r0, _022DE6B8 ; =ov00_02326CD8
	ldr r1, [r0]
	cmp r1, #0
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0, #0x14]
	cmp r0, #0
	beq _022DE678
	bl Dwc_Http_Abort
_022DE678:
	bl DWC_Auth_Abort
	ldr r0, _022DE6B8 ; =ov00_02326CD8
	ldr r1, [r0]
	add r0, r1, #0x1000
	ldr r0, [r0, #0x188]
	cmp r0, #0
	beq _022DE6A0
	add r0, r1, #0x11c
	add r0, r0, #0x1000
	bl OS_JoinThread
_022DE6A0:
	ldr r0, _022DE6B8 ; =ov00_02326CD8
	mvn r1, #6
	ldr r0, [r0]
	add r0, r0, #0x1000
	str r1, [r0, #4]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DE6B8: .word ov00_02326CD8
	arm_func_end Dwc_Netcheck_Abort

	arm_func_start Dwc_Netcheck_GetError
Dwc_Netcheck_GetError: ; 0x022DE6BC
	stmdb sp!, {r4, lr}
	ldr r0, _022DE6F8 ; =ov00_02326CD8
	ldr r0, [r0]
	add r0, r0, #0x1dc
	add r0, r0, #0x1000
	bl OS_LockMutex
	ldr r0, _022DE6F8 ; =ov00_02326CD8
	ldr r1, [r0]
	add r0, r1, #0x1dc
	add r1, r1, #0x1000
	add r0, r0, #0x1000
	ldr r4, [r1]
	bl OS_UnlockMutex
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DE6F8: .word ov00_02326CD8
	arm_func_end Dwc_Netcheck_GetError

	arm_func_start Dwc_Netcheck_GetReturnCode
Dwc_Netcheck_GetReturnCode: ; 0x022DE6FC
	ldr r0, _022DE710 ; =ov00_02326CD8
	ldr r0, [r0]
	add r0, r0, #0x1000
	ldr r0, [r0, #4]
	bx lr
	.align 2, 0
_022DE710: .word ov00_02326CD8
	arm_func_end Dwc_Netcheck_GetReturnCode

	arm_func_start Dwci_Netcheck_StartThread
Dwci_Netcheck_StartThread: ; 0x022DE714
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r0, _022DE794 ; =ov00_02326CD8
	ldr r1, [r0]
	add r0, r1, #0x1000
	ldr r0, [r0, #0x188]
	cmp r0, #0
	beq _022DE74C
	add r0, r1, #0x11c
	add r0, r0, #0x1000
	bl OS_IsThreadTerminated
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r3, pc}
_022DE74C:
	ldr r0, _022DE794 ; =ov00_02326CD8
	mov r3, #0x1000
	ldr r2, [r0]
	ldr r1, _022DE798 ; =Dwci_Netcheck_Thread
	add r0, r2, #0x11c
	str r3, [sp]
	mov ip, #0x10
	add r0, r0, #0x1000
	add r3, r2, #0x1000
	str ip, [sp, #4]
	bl OS_CreateThread
	ldr r0, _022DE794 ; =ov00_02326CD8
	ldr r0, [r0]
	add r0, r0, #0x11c
	add r0, r0, #0x1000
	bl OS_WakeupThreadDirect
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022DE794: .word ov00_02326CD8
_022DE798: .word Dwci_Netcheck_Thread
	arm_func_end Dwci_Netcheck_StartThread

	arm_func_start Dwci_Netcheck_Thread
Dwci_Netcheck_Thread: ; 0x022DE79C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x29c
	ldr r5, _022DF628 ; =ov00_02326CD8
	mov sb, #0
	ldr r0, [r5]
	mov fp, sb
	add r0, r0, #0x1000
	ldr r7, [r0, #0x108]
	ldr r8, [r0, #0x10c]
	mvn r0, #2
	str r0, [sp, #0x20]
	sub r0, r0, #1
	str r0, [sp, #0x24]
	ldr r0, [sp, #0x20]
	mov sl, sb
	sub r0, r0, #2
	str r0, [sp, #0x28]
	ldr r0, _022DF62C ; =0x00009C40
	mov r4, sb
	mov r0, r0, lsr #1
	str r0, [sp, #0x18]
	ldr r0, [sp, #0x20]
	add r0, r0, #1
	str r0, [sp, #0x1c]
_022DE7FC:
	ldr r0, _022DF630 ; =ov00_02319084
	ldr r1, _022DF634 ; =ov00_02326CF0
	ldr r0, [r0]
	str r0, [r5, #0x18]
	mov r0, #1
	str r0, [r5, #0x1c]
	mov r0, #0x1000
	str r0, [r5, #0x20]
	str r7, [r5, #0x24]
	ldr r0, [sp, #0x18]
	str r8, [r5, #0x28]
	str r0, [r5, #0x30]
	ldr r0, [r5]
	add r2, r0, #0x1000
	ldr r0, [sp, #0x1c]
	str r0, [r2, #4]
	ldr r0, [r5, #0x14]
	bl Dwc_Http_Create
	cmp r0, #0
	beq _022DE864
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #1
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DE864:
	ldr r0, [r5, #0x14]
	bl Dwc_Http_FinishHeader
	cmp r0, #0
	beq _022DE88C
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #1
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DE88C:
	ldr r0, _022DF638 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	bl OS_GetThreadPriority
	sub r1, r0, #1
	ldr r0, [r5, #0x14]
	bl Dwc_Http_StartThread
	ldr r1, [r5, #0x14]
	add r0, r1, #0x1000
	ldr r0, [r0, #0xba4]
	cmp r0, #0
	beq _022DE8C4
	add r0, r1, #0x338
	add r0, r0, #0x1800
	bl OS_JoinThread
_022DE8C4:
	ldr r0, [r5, #0x14]
	add r1, r0, #0x1000
	ldr r1, [r1, #0x20]
	cmp r1, #2
	beq _022DE8E4
	cmp r1, #8
	beq _022DE910
	b _022DE8F8
_022DE8E4:
	ldr r0, _022DF628 ; =ov00_02326CD8
	mvn r1, #0
	ldr r0, [r0]
	add r0, r0, #0x1000
	str r1, [r0, #4]
_022DE8F8:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #3
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DE910:
	mov r1, #0
	bl Dwc_Http_ParseResult
	cmp r0, #1
	beq _022DE938
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #2
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DE938:
	ldr r0, [r5, #0x14]
	ldr r1, _022DF63C ; =ov00_02319198
	bl Dwc_Http_GetResult
	bl atoi
	mov r6, r0
	ldr r0, _022DF640 ; =errno
	ldr r0, [r0]
	cmp r0, #0x22
	bne _022DE968
	mov r0, #2
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DE968:
	cmp r6, #0xc8
	beq _022DE980
	ldr r0, _022DF644 ; =0x0000012E
	cmp r6, r0
	beq _022DE994
	b _022DEC7C
_022DE980:
	ldr r0, [r5, #0x14]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x12c]
	str r0, [r5, #8]
	b _022DEC94
_022DE994:
	mov r0, #1
	str r0, [r5, #4]
	ldr r0, [r5]
	add r0, r0, #0x1000
	ldr r1, [r0, #0x118]
	cmp r1, #0
	beq _022DEBE4
	ldr r1, _022DF628 ; =ov00_02326CD8
	mvn r2, #5
	str r2, [r0, #4]
	ldr r0, [r1, #0x14]
	bl Dwc_Http_Destroy
	ldr r0, _022DF648 ; =ov00_02318BC8
	ldr r2, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0]
	mov r1, #0
	str r0, [r2, #0x18]
	str r1, [r2, #0x1c]
	mov r1, #0x200
	str r1, [r2, #0x20]
	str r7, [r2, #0x24]
	ldr r3, _022DF64C ; =0x00004E20
	str r8, [r2, #0x28]
	ldr r1, _022DF650 ; =ov00_023191A4
	str r3, [r2, #0x30]
	bl strcmp
	cmp r0, #0
	ldrne r0, _022DF628 ; =ov00_02326CD8
	movne r1, #1
	strne r1, [r0, #0x2c]
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r1, _022DF634 ; =ov00_02326CF0
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Create
	cmp r0, #0
	beq _022DEA3C
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #1
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEA3C:
	add r0, sp, #0x44
	bl Dwc_Auth_GetCalInfoFromNVram
	cmp r0, #0
	beq _022DEA68
	ldr r0, _022DF628 ; =ov00_02326CD8
	add r1, sp, #0x44
	ldr r0, [r0, #0x14]
	mov r2, #1
	bl Dwc_Auth_SetCalInfoToHttp
	cmp r0, #0
	bne _022DEA80
_022DEA68:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #8
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEA80:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r1, _022DF654 ; =ov00_023191C4
	ldr r0, [r0, #0x14]
	ldr r2, _022DF658 ; =ov00_023191CC
	mov r3, #7
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	bne _022DEAD8
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0]
	add r0, r0, #0x1000
	ldr r4, [r0, #0x118]
	mov r0, r4
	bl strlen
	ldr r1, _022DF628 ; =ov00_02326CD8
	mov r3, r0
	ldr r0, [r1, #0x14]
	ldr r1, _022DF65C ; =ov00_023191D4
	mov r2, r4
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	beq _022DEAF0
_022DEAD8:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #8
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEAF0:
	ldr r1, _022DF628 ; =ov00_02326CD8
	ldr r0, _022DF660 ; =ov00_023190FC
	ldr r1, [r1]
	mov r2, #0
	add r1, r1, #0x1000
	ldr r1, [r1, #0x118]
	blx r8
	ldr r1, _022DF628 ; =ov00_02326CD8
	mov r2, #0
	ldr r0, [r1]
	add r0, r0, #0x1000
	str r2, [r0, #0x118]
	ldr r0, [r1, #0x14]
	bl Dwc_Http_FinishHeader
	cmp r0, #0
	beq _022DEB48
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #1
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEB48:
	ldr r0, _022DF638 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	bl OS_GetThreadPriority
	ldr r2, _022DF628 ; =ov00_02326CD8
	sub r1, r0, #1
	ldr r0, [r2, #0x14]
	bl Dwc_Http_StartThread
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r1, [r0, #0x14]
	add r0, r1, #0x1000
	ldr r0, [r0, #0xba4]
	cmp r0, #0
	beq _022DEB88
	add r0, r1, #0x338
	add r0, r0, #0x1800
	bl OS_JoinThread
_022DEB88:
	ldr r2, _022DF628 ; =ov00_02326CD8
	ldr r0, [r2, #0x14]
	add r1, r0, #0x1000
	ldr r1, [r1, #0x20]
	cmp r1, #2
	beq _022DEBAC
	cmp r1, #8
	beq _022DEBD4
	b _022DEBBC
_022DEBAC:
	ldr r0, [r2]
	mvn r1, #0
	add r0, r0, #0x1000
	str r1, [r0, #4]
_022DEBBC:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #3
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEBD4:
	bl Dwc_Http_Destroy
	mov r0, #7
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEBE4:
	ldr r0, [r5, #0x14]
	add r1, r0, #0x1000
	ldr r1, [r1, #0xa08]
	str r1, [sp, #0x14]
	cmp r1, #0
	bne _022DEC0C
	bl Dwc_Http_Destroy
	mov r0, #2
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEC0C:
	mov r0, r1
	bl strlen
	add r1, r0, #1
	ldr r0, _022DF664 ; =ov00_02319130
	blx r7
	ldr r1, [r5]
	add r1, r1, #0x1000
	str r0, [r1, #0x114]
	ldr r0, [r5]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x114]
	str r0, [sp, #4]
	cmp r0, #0
	bne _022DEC5C
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #4
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEC5C:
	ldr r0, [sp, #0x14]
	bl strlen
	mov r2, r0
	ldr r1, [sp, #0x14]
	ldr r0, [sp, #4]
	add r2, r2, #1
	bl strncpy
	b _022DEC94
_022DEC7C:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #0xa
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEC94:
	ldr r0, [r5, #0x14]
	bl Dwc_Http_Destroy
	add r0, sp, #0x30
	bl DWCi_BM_GetWiFiInfo
	ldr r2, [sp, #0x30]
	ldr r1, [sp, #0x34]
	mov r0, #0
	cmp r1, r0
	cmpeq r2, r4
	bne _022DEDCC
	ldr r1, [r5]
	ldr r0, _022DF668 ; =ov00_02326D0C
	add r2, r1, #0x1000
	ldr r1, [sp, #0x20]
	str r1, [r2, #4]
	mov r2, #0
	mov r1, r0
	strh r2, [r1]
	strb r2, [r1, #0x34]
	ldr r1, [r5]
	add r2, r1, #0x1000
	ldr r3, [r2, #0x108]
	mov r1, r0
	str r3, [r1, #0x40]
	ldr r2, [r2, #0x10c]
	str r2, [r1, #0x44]
	ldr r1, [r5, #0x14]
	bl DWC_Auth_Create
	cmp r0, #0
	beq _022DED18
	mov r0, #5
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DED18:
	bl Dwc_Auth_Join
	bl DWC_Auth_GetError
	cmp r0, #0x15
	beq _022DEDC8
	bl DWC_Auth_GetError
	cmp r0, #9
	bne _022DED4C
	ldr r0, _022DF628 ; =ov00_02326CD8
	mvn r1, #0
	ldr r0, [r0]
	add r0, r0, #0x1000
	str r1, [r0, #4]
	b _022DEDB8
_022DED4C:
	add r0, sp, #0xd8
	bl DWC_Auth_GetResult
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0xc]
	cmp r0, #1
	bne _022DEDA4
	ldr r1, [sp, #0xd8]
	ldr r0, _022DF66C ; =0xFFFFA4FA
	cmp r1, r0
	beq _022DED80
	bl DWC_Auth_GetError
	cmp r0, #0xb
	bne _022DEDA4
_022DED80:
	ldr r0, _022DF628 ; =ov00_02326CD8
	mov r1, #0
	ldr r0, [r0]
	add r0, r0, #0x1000
	str r1, [r0, #4]
	bl DWC_Auth_Destroy
	mov r0, #0xb
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEDA4:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r1, [sp, #0xd8]
	ldr r0, [r0]
	add r0, r0, #0x1000
	str r1, [r0, #4]
_022DEDB8:
	bl DWC_Auth_Destroy
	mov r0, #6
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEDC8:
	bl DWC_Auth_Destroy
_022DEDCC:
	cmp r6, #0xc8
	bne _022DEDF4
	ldr r0, _022DF628 ; =ov00_02326CD8
	mov r2, #0
	ldr r1, [r0]
	mov r0, #0xb
	add r1, r1, #0x1000
	str r2, [r1, #4]
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEDF4:
	ldr r0, [r5]
	ldr r1, _022DF650 ; =ov00_023191A4
	add r2, r0, #0x1000
	ldr r0, [sp, #0x24]
	str r0, [r2, #4]
	ldr r0, _022DF648 ; =ov00_02318BC8
	mov r2, #0
	ldr r0, [r0]
	str r0, [r5, #0x18]
	str r2, [r5, #0x1c]
	mov r2, #0x1000
	str r2, [r5, #0x20]
	str r7, [r5, #0x24]
	ldr r2, _022DF62C ; =0x00009C40
	str r8, [r5, #0x28]
	str r2, [r5, #0x30]
	bl strcmp
	cmp r0, #0
	movne r0, #1
	strne r0, [r5, #0x2c]
	ldr r0, [r5, #0x14]
	ldr r1, _022DF634 ; =ov00_02326CF0
	bl Dwc_Http_Create
	cmp r0, #0
	beq _022DEE70
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #1
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEE70:
	add r0, sp, #0x44
	bl Dwc_Auth_GetCalInfoFromNVram
	cmp r0, #0
	beq _022DEE98
	ldr r0, [r5, #0x14]
	add r1, sp, #0x44
	mov r2, #1
	bl Dwc_Auth_SetCalInfoToHttp
	cmp r0, #0
	bne _022DEEB0
_022DEE98:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #8
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEEB0:
	ldr r0, [r5, #0x14]
	ldr r1, _022DF654 ; =ov00_023191C4
	ldr r2, _022DF670 ; =ov00_023191E4
	mov r3, #5
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	bne _022DEEFC
	ldr r0, [r5]
	add r0, r0, #0x1000
	ldr r6, [r0, #0x114]
	mov r0, r6
	bl strlen
	mov r3, r0
	ldr r0, [r5, #0x14]
	ldr r1, _022DF674 ; =ov00_023191EC
	mov r2, r6
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	beq _022DEF14
_022DEEFC:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #8
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEF14:
	ldr r1, [r5]
	ldr r0, _022DF678 ; =ov00_023190E0
	add r1, r1, #0x1000
	ldr r1, [r1, #0x114]
	mov r2, #0
	blx r8
	ldr r0, [r5]
	add r1, r0, #0x1000
	mov r0, #0
	str r0, [r1, #0x114]
	ldr r0, [r5, #0x14]
	bl Dwc_Http_FinishHeader
	cmp r0, #0
	beq _022DEF64
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #1
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEF64:
	ldr r0, _022DF638 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	bl OS_GetThreadPriority
	sub r1, r0, #1
	ldr r0, [r5, #0x14]
	bl Dwc_Http_StartThread
	ldr r1, [r5, #0x14]
	add r0, r1, #0x1000
	ldr r0, [r0, #0xba4]
	cmp r0, #0
	beq _022DEF9C
	add r0, r1, #0x338
	add r0, r0, #0x1800
	bl OS_JoinThread
_022DEF9C:
	ldr r0, [r5, #0x14]
	add r1, r0, #0x1000
	ldr r1, [r1, #0x20]
	cmp r1, #2
	beq _022DF000
	cmp r1, #3
	beq _022DEFC4
	cmp r1, #8
	beq _022DF02C
	b _022DF014
_022DEFC4:
	bl Dwc_Http_Destroy
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r1, [r0, #0xc]
	cmp r1, #1
	bne _022DEFF4
	ldr r0, [r0]
	mov r2, #0
	add r1, r0, #0x1000
	mov r0, #0xb
	str r2, [r1, #4]
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DEFF4:
	mov r0, #3
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF000:
	ldr r0, _022DF628 ; =ov00_02326CD8
	mvn r1, #0
	ldr r0, [r0]
	add r0, r0, #0x1000
	str r1, [r0, #4]
_022DF014:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #3
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF02C:
	mov r1, #0
	bl Dwc_Http_ParseResult
	cmp r0, #1
	beq _022DF054
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #2
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF054:
	ldr r0, [r5, #0x14]
	ldr r1, _022DF63C ; =ov00_02319198
	bl Dwc_Http_GetResult
	bl atoi
	mov r6, r0
	ldr r0, _022DF640 ; =errno
	ldr r0, [r0]
	cmp r0, #0x22
	bne _022DF090
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #2
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF090:
	cmp r6, #0xc8
	beq _022DF0E4
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	ldr r1, _022DF628 ; =ov00_02326CD8
	ldr r0, [r1, #0xc]
	cmp r0, #1
	ldreq r0, _022DF644 ; =0x0000012E
	cmpeq r6, r0
	bne _022DF0D8
	ldr r0, [r1]
	mov r2, #0
	add r1, r0, #0x1000
	mov r0, #0xb
	str r2, [r1, #4]
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF0D8:
	mov r0, #2
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF0E4:
	ldr r0, [r5, #0x14]
	ldr r1, _022DF67C ; =ov00_023191F4
	add r2, sp, #0x2c
	mov r3, #4
	bl Dwc_Http_GetBase64DecodedResult
	cmp r0, #0
	bgt _022DF118
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #9
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF118:
	add r0, sp, #0x2c
	bl atoi
	ldr r1, _022DF640 ; =errno
	ldr r1, [r1]
	cmp r1, #0x22
	bne _022DF148
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #9
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF148:
	ldr r1, [r5, #0xc]
	cmp r1, #1
	cmpeq r0, #0x72
	bne _022DF178
	ldr r0, _022DF628 ; =ov00_02326CD8
	mov r2, #0
	ldr r1, [r0]
	mov r0, #0xb
	add r1, r1, #0x1000
	str r2, [r1, #4]
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF178:
	cmp r0, #0x64
	blt _022DF198
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #6
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF198:
	mov r2, #0
	ldr r0, [r5, #0x14]
	ldr r1, _022DF680 ; =ov00_02319200
	mov r3, r2
	bl Dwc_Http_GetBase64DecodedResult
	str r0, [sp, #0x10]
	cmp r0, #0
	bgt _022DF1D0
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #9
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF1D0:
	mov r2, #0
	ldr r0, [r5, #0x14]
	ldr r1, _022DF684 ; =ov00_02319204
	mov r3, r2
	bl Dwc_Http_GetBase64DecodedResult
	str r0, [sp, #0xc]
	cmp r0, #0
	bgt _022DF208
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #9
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF208:
	mov r2, #0
	ldr r0, [r5, #0x14]
	ldr r1, _022DF688 ; =ov00_0231920C
	mov r3, r2
	bl Dwc_Http_GetBase64DecodedResult
	ldr r1, [sp, #0x10]
	mov r6, r0
	ldr r0, _022DF68C ; =ov00_0231914C
	add r1, r1, #1
	blx r7
	movs sb, r0
	bne _022DF250
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #4
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF250:
	ldr r1, [sp, #0xc]
	ldr r0, _022DF690 ; =ov00_02319158
	add r1, r1, #1
	blx r7
	movs fp, r0
	bne _022DF280
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #4
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF280:
	cmp r6, #0
	ble _022DF2B4
	ldr r0, _022DF694 ; =ov00_02319168
	add r1, r6, #1
	blx r7
	movs sl, r0
	bne _022DF2B4
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #4
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF2B4:
	ldr r0, [sp, #0x10]
	ldr r1, _022DF680 ; =ov00_02319200
	add r3, r0, #1
	ldr r0, [r5, #0x14]
	mov r2, sb
	bl Dwc_Http_GetBase64DecodedResult
	cmp r0, #0
	bge _022DF2EC
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #9
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF2EC:
	ldr r1, [sp, #0xc]
	mov r2, fp
	add r3, r1, #1
	mov r1, #0
	strb r1, [sb, r0]
	ldr r0, [r5, #0x14]
	ldr r1, _022DF684 ; =ov00_02319204
	bl Dwc_Http_GetBase64DecodedResult
	cmp r0, #0
	bge _022DF32C
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #9
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF32C:
	mov r1, #0
	strb r1, [fp, r0]
	mov r0, r1
	cmp r6, #0
	str r0, [sp, #8]
	ble _022DF3C8
	ldr r0, [r5, #0x14]
	ldr r1, _022DF688 ; =ov00_0231920C
	add r3, r6, #1
	mov r2, sl
	bl Dwc_Http_GetBase64DecodedResult
	cmp r0, #0
	bge _022DF378
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #9
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF378:
	mov r1, #0
	strb r1, [sl, r0]
	mov r0, sl
	bl atoi
	ldr r1, _022DF640 ; =errno
	ldr r1, [r1]
	cmp r1, #0x22
	bne _022DF3B0
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #9
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF3B0:
	mov r1, #0x3e8
	mul r1, r0, r1
	ldr r0, _022DF698 ; =0x0002BF20
	str r1, [sp, #8]
	cmp r1, r0
	strgt r0, [sp, #8]
_022DF3C8:
	ldr r0, [r5, #0x14]
	bl Dwc_Http_Destroy
	ldr r0, [r5]
	ldr r1, _022DF634 ; =ov00_02326CF0
	add r2, r0, #0x1000
	ldr r0, [sp, #0x28]
	str r0, [r2, #4]
	str sb, [r5, #0x18]
	mov r0, #0
	str r0, [r5, #0x1c]
	mov r0, #0x1000
	str r0, [r5, #0x20]
	str r7, [r5, #0x24]
	ldr r0, _022DF69C ; =0x0001D4C0
	str r8, [r5, #0x28]
	str r0, [r5, #0x30]
	ldr r0, [r5, #0x14]
	bl Dwc_Http_Create
	cmp r0, #0
	beq _022DF430
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #1
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF430:
	ldr r0, [r5, #0x14]
	mov r1, fp
	bl Dwc_Http_Add_Body
	cmp r0, #0
	beq _022DF45C
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #8
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF45C:
	ldr r0, [r5, #0x14]
	bl Dwc_Http_FinishHeader
	cmp r0, #0
	beq _022DF484
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #1
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF484:
	ldr r0, _022DF638 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	bl OS_GetThreadPriority
	sub r1, r0, #1
	ldr r0, [r5, #0x14]
	bl Dwc_Http_StartThread
	ldr r1, [r5, #0x14]
	add r0, r1, #0x1000
	ldr r0, [r0, #0xba4]
	cmp r0, #0
	beq _022DF4BC
	add r0, r1, #0x338
	add r0, r0, #0x1800
	bl OS_JoinThread
_022DF4BC:
	ldr r0, [r5, #0x14]
	add r1, r0, #0x1000
	ldr r1, [r1, #0x20]
	cmp r1, #2
	beq _022DF4DC
	cmp r1, #8
	beq _022DF508
	b _022DF4F0
_022DF4DC:
	ldr r0, _022DF628 ; =ov00_02326CD8
	mvn r1, #0
	ldr r0, [r0]
	add r0, r0, #0x1000
	str r1, [r0, #4]
_022DF4F0:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #3
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF508:
	mov r1, #1
	bl Dwc_Http_ParseResult
	cmp r0, #1
	beq _022DF530
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #2
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF530:
	ldr r0, [r5, #0x14]
	add r1, r0, #0x1000
	ldr r6, [r1, #0xa08]
	cmp r6, #0
	bne _022DF554
	bl Dwc_Http_Destroy
	mov r0, #2
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF554:
	mov r0, r6
	bl strlen
	add r1, r0, #1
	ldr r0, _022DF6A0 ; =ov00_02319178
	blx r7
	ldr r1, [r5]
	add r1, r1, #0x1000
	str r0, [r1, #0x118]
	ldr r0, [r5]
	add r0, r0, #0x1000
	ldr r0, [r0, #0x118]
	str r0, [sp]
	cmp r0, #0
	bne _022DF5A4
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl Dwc_Http_Destroy
	mov r0, #4
	bl Dwci_Netcheck_SetError
	b _022DF5D4
_022DF5A4:
	mov r0, r6
	bl strlen
	mov r2, r0
	ldr r0, [sp]
	mov r1, r6
	add r2, r2, #1
	bl strncpy
	ldr r0, [r5, #0x14]
	bl Dwc_Http_Destroy
	ldr r0, [sp, #8]
	bl OS_Sleep
	b _022DE7FC
_022DF5D4:
	cmp sb, #0
	beq _022DF5EC
	ldr r0, _022DF6A4 ; =ov00_02319214
	mov r1, sb
	mov r2, #0
	blx r8
_022DF5EC:
	cmp fp, #0
	beq _022DF604
	ldr r0, _022DF6A8 ; =ov00_02319220
	mov r1, fp
	mov r2, #0
	blx r8
_022DF604:
	cmp sl, #0
	addeq sp, sp, #0x29c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, _022DF6AC ; =ov00_0231922C
	mov r1, sl
	mov r2, #0
	blx r8
	add sp, sp, #0x29c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022DF628: .word ov00_02326CD8
_022DF62C: .word 0x00009C40
_022DF630: .word ov00_02319084
_022DF634: .word ov00_02326CF0
_022DF638: .word OSi_ThreadInfo
_022DF63C: .word ov00_02319198
_022DF640: .word errno
_022DF644: .word 0x0000012E
_022DF648: .word ov00_02318BC8
_022DF64C: .word 0x00004E20
_022DF650: .word ov00_023191A4
_022DF654: .word ov00_023191C4
_022DF658: .word ov00_023191CC
_022DF65C: .word ov00_023191D4
_022DF660: .word ov00_023190FC
_022DF664: .word ov00_02319130
_022DF668: .word ov00_02326D0C
_022DF66C: .word 0xFFFFA4FA
_022DF670: .word ov00_023191E4
_022DF674: .word ov00_023191EC
_022DF678: .word ov00_023190E0
_022DF67C: .word ov00_023191F4
_022DF680: .word ov00_02319200
_022DF684: .word ov00_02319204
_022DF688: .word ov00_0231920C
_022DF68C: .word ov00_0231914C
_022DF690: .word ov00_02319158
_022DF694: .word ov00_02319168
_022DF698: .word 0x0002BF20
_022DF69C: .word 0x0001D4C0
_022DF6A0: .word ov00_02319178
_022DF6A4: .word ov00_02319214
_022DF6A8: .word ov00_02319220
_022DF6AC: .word ov00_0231922C
	arm_func_end Dwci_Netcheck_Thread

	arm_func_start Dwci_Netcheck_SetError
Dwci_Netcheck_SetError: ; 0x022DF6B0
	stmdb sp!, {r4, lr}
	ldr r1, _022DF6F0 ; =ov00_02326CD8
	mov r4, r0
	ldr r0, [r1]
	add r0, r0, #0x1dc
	add r0, r0, #0x1000
	bl OS_LockMutex
	ldr r1, _022DF6F0 ; =ov00_02326CD8
	ldr r0, [r1]
	add r0, r0, #0x1000
	str r4, [r0]
	ldr r0, [r1]
	add r0, r0, #0x1dc
	add r0, r0, #0x1000
	bl OS_UnlockMutex
	ldmia sp!, {r4, pc}
	.align 2, 0
_022DF6F0: .word ov00_02326CD8
	arm_func_end Dwci_Netcheck_SetError

	arm_func_start Dwc_Auth_SetNasTimeDiff
Dwc_Auth_SetNasTimeDiff: ; 0x022DF6F4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x3c
	mov r6, r0
	bl strlen
	mov r4, r0
	ldr r0, _022DF900 ; =ov00_02319298
	bl strlen
	cmp r4, r0
	ldreqsb r0, [r6, #7]
	cmpeq r0, #0x20
	ldreqsb r0, [r6, #0xb]
	cmpeq r0, #0x20
	ldreqsb r0, [r6, #0x10]
	cmpeq r0, #0x20
	ldreqsb r0, [r6, #0x13]
	cmpeq r0, #0x3a
	ldreqsb r0, [r6, #0x16]
	cmpeq r0, #0x3a
	ldreqsb r0, [r6, #0x19]
	cmpeq r0, #0x20
	bne _022DF8F4
	add r0, sp, #0x2c
	add r1, sp, #0x20
	bl RTC_GetDateTime
	cmp r0, #0
	bne _022DF8F4
	add r0, sp, #0x2c
	add r1, sp, #0x20
	bl RTC_ConvertDateTimeToSecond
	mov r4, r0
	mov r5, r1
	mvn r0, #0
	cmp r5, r0
	cmpeq r4, r0
	beq _022DF8F4
	add r0, sp, #0
	mov r1, r6
	bl strcpy
	mov r2, #0
	ldr r1, _022DF904 ; =errno
	add r0, sp, #0xc
	strb r2, [sp, #7]
	strb r2, [sp, #0xb]
	strb r2, [sp, #0x10]
	strb r2, [sp, #0x13]
	strb r2, [sp, #0x16]
	strb r2, [sp, #0x19]
	str r2, [r1]
	bl atoi
	ldr r1, _022DF904 ; =errno
	str r0, [sp, #0x2c]
	ldr r1, [r1]
	cmp r1, #0x22
	beq _022DF8F4
	sub r1, r0, #0x7d0
	mov r0, #0xd
	ldr r7, _022DF908 ; =ov00_02319268
	str r1, [sp, #0x2c]
	str r0, [sp, #0x30]
	mov r8, #0
	add r6, sp, #8
_022DF7E8:
	ldr r0, [r7, r8, lsl #2]
	mov r1, r6
	bl strcmp
	cmp r0, #0
	addeq r0, r8, #1
	streq r0, [sp, #0x30]
	beq _022DF810
	add r8, r8, #1
	cmp r8, #0xc
	blt _022DF7E8
_022DF810:
	ldr r0, [sp, #0x30]
	cmp r0, #0xc
	bhi _022DF8F4
	ldr r1, _022DF904 ; =errno
	mov r2, #0
	add r0, sp, #5
	str r2, [r1]
	bl atoi
	ldr r1, _022DF904 ; =errno
	str r0, [sp, #0x34]
	ldr r0, [r1]
	cmp r0, #0x22
	beq _022DF8F4
	mov r2, #0
	add r0, sp, #0x11
	str r2, [r1]
	bl atoi
	ldr r1, _022DF904 ; =errno
	str r0, [sp, #0x20]
	ldr r0, [r1]
	cmp r0, #0x22
	beq _022DF8F4
	mov r2, #0
	add r0, sp, #0x14
	str r2, [r1]
	bl atoi
	ldr r1, _022DF904 ; =errno
	str r0, [sp, #0x24]
	ldr r0, [r1]
	cmp r0, #0x22
	beq _022DF8F4
	mov r2, #0
	add r0, sp, #0x17
	str r2, [r1]
	bl atoi
	ldr r1, _022DF904 ; =errno
	str r0, [sp, #0x28]
	ldr r0, [r1]
	cmp r0, #0x22
	beq _022DF8F4
	add r0, sp, #0x2c
	add r1, sp, #0x20
	bl RTC_ConvertDateTimeToSecond
	mvn r2, #0
	cmp r1, r2
	cmpeq r0, r2
	beq _022DF8F4
	ldr r2, _022DF90C ; =DWCnastimediffvalid
	subs r0, r4, r0
	str r0, [r2, #0xc]
	sbc r0, r5, r1
	str r0, [r2, #0x10]
	stmib r2, {r4, r5}
	mov r0, #1
	str r0, [r2]
	add sp, sp, #0x3c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022DF8F4:
	mov r0, #0
	add sp, sp, #0x3c
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022DF900: .word ov00_02319298
_022DF904: .word errno
_022DF908: .word ov00_02319268
_022DF90C: .word DWCnastimediffvalid
	arm_func_end Dwc_Auth_SetNasTimeDiff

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
	bl Dwc_Http_Destroy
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
	bl Dwc_Http_Create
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
	bl Dwc_Auth_GetCalInfoFromNVram
	cmp r0, #0
	beq _022DFB00
	ldr r0, _022DFC38 ; =ov00_02326D68
	add r1, sp, #0x1c
	ldr r0, [r0]
	mov r2, #0
	add r0, r0, #8
	bl Dwc_Auth_SetCalInfoToHttp
	cmp r0, #0
	bne _022DFB28
_022DFB00:
	ldr r0, _022DFC38 ; =ov00_02326D68
	ldr r0, [r0]
	add r0, r0, #8
	bl Dwc_Http_Destroy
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
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	bne _022DFB70
	ldr r0, _022DFC38 ; =ov00_02326D68
	ldr r1, _022DFC54 ; =ov00_02319308
	ldr r0, [r0]
	mov r2, r5
	add r0, r0, #8
	mov r3, #4
	bl Dwc_Http_Add_PostBase64Item
	cmp r0, #0
	beq _022DFB98
_022DFB70:
	ldr r0, _022DFC38 ; =ov00_02326D68
	ldr r0, [r0]
	add r0, r0, #8
	bl Dwc_Http_Destroy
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
	bl Dwc_Http_FinishHeader
	cmp r0, #0
	beq _022DFBD8
	ldr r0, _022DFC38 ; =ov00_02326D68
	ldr r0, [r0]
	add r0, r0, #8
	bl Dwc_Http_Destroy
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
	bl Dwc_Http_StartThread
	ldr r0, _022DFC38 ; =ov00_02326D68
	ldr r1, [r0]
	add r0, r1, #0x1000
	ldr r0, [r0, #0xbac]
	cmp r0, #0
	addne sp, sp, #0xb0
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, pc}
	add r0, r1, #8
	bl Dwc_Http_Destroy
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
	bl Dwci_Svl_ParseHttp
	cmp r0, #0
	bne _022DFCDC
	ldr r0, _022DFD28 ; =ov00_02326D68
	ldr r0, [r0]
	add r0, r0, #8
	bl Dwc_Http_Destroy
	mov r0, #4
	ldmia sp!, {r3, pc}
_022DFCDC:
	ldr r0, _022DFD28 ; =ov00_02326D68
	ldr r0, [r0]
	add r0, r0, #8
	bl Dwc_Http_Destroy
	mov r0, #3
	ldmia sp!, {r3, pc}
_022DFCF4:
	add r0, r1, #8
	bl Dwc_Http_Destroy
	mov r0, #5
	ldmia sp!, {r3, pc}
_022DFD04:
	add r0, r1, #8
	bl Dwc_Http_Destroy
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

	arm_func_start Dwci_Svl_ParseHttp
Dwci_Svl_ParseHttp: ; 0x022DFD30
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r0, _022DFF20 ; =ov00_02326D68
	mov r1, #0
	ldr r4, [r0]
	add r0, r4, #8
	bl Dwc_Http_ParseResult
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
	bl Dwc_Http_GetResult
	cmp r0, #0
	beq _022DFD84
	bl Dwc_Auth_SetNasTimeDiff
_022DFD84:
	ldr r1, _022DFF2C ; =ov00_02319314
	add r0, r4, #8
	bl Dwc_Http_GetResult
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
	ldr r1, _022DFF30 ; =errno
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
	bl Dwc_Http_GetBase64DecodedResult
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
	ldr r1, _022DFF30 ; =errno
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
	bl Dwc_Http_GetBase64DecodedResult
	ldr r0, _022DFF20 ; =ov00_02326D68
	ldr r1, _022DFF44 ; =ov00_02319334
	ldr r2, [r0]
	add r0, r4, #8
	add r2, r2, #0x1000
	ldr r2, [r2, #0xc1c]
	mov r3, #0x12c
	add r2, r2, #0x45
	bl Dwc_Http_GetBase64DecodedResult
	ldr r1, _022DFF48 ; =ov00_02319344
	add r2, sp, #0
	add r0, r4, #8
	mov r3, #1
	bl Dwc_Http_GetBase64DecodedResult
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
_022DFF30: .word errno
_022DFF34: .word 0xFFFF9E58
_022DFF38: .word ov00_02319320
_022DFF3C: .word 0xFFFFA240
_022DFF40: .word ov00_0231932C
_022DFF44: .word ov00_02319334
_022DFF48: .word ov00_02319344
	arm_func_end Dwci_Svl_ParseHttp

	arm_func_start DWC_Auth_Base64Encode
DWC_Auth_Base64Encode: ; 0x022DFF4C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	ldr r4, _022E00CC ; =0xAAAAAAAB
	str r2, [sp]
	umull r4, r5, r1, r4
	mov r6, #3
	mov r5, r5, lsr #1
	umull r4, r5, r6, r5
	mov sl, r0
	subs r5, r1, r4
	movne r5, #4
	ldr r2, _022E00CC ; =0xAAAAAAAB
	ldr r0, [sp]
	moveq r5, #0
	cmp r0, #0
	umull r0, r4, r1, r2
	mov r4, r4, lsr #1
	addeq sp, sp, #8
	add r0, r5, r4, lsl #2
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r3, r0
	addlo sp, sp, #8
	mvnlo r0, #0
	ldmloia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r7, sl, r1
	ldr r8, [sp]
	cmp sl, r7
	beq _022E00BC
	sub fp, r2, #0x80000000
	ldr r5, _022E00D0 ; =ov00_02319350
	mov r4, fp
_022DFFC8:
	sub sb, r7, sl
	mov r0, sb, lsl #3
	smull r1, r2, r4, r0
	add r2, r2, r0, lsr #31
	mov r1, #6
	smull r2, r3, r1, r2
	subs r2, r0, r2
	smull r1, r2, fp, r0
	movne r3, #1
	moveq r3, #0
	add r2, r2, r0, lsr #31
	cmp sb, #3
	add r6, r2, r3
	movge sb, #3
	add r0, sp, #4
	mov r1, #0
	mov r2, #3
	bl MI_CpuFill8
	mov r0, sl
	add r1, sp, #4
	mov r2, sb
	bl MI_CpuCopy8
	ldrb r0, [sp, #4]
	ldr r1, [r5]
	cmp r6, #2
	mov r0, r0, asr #2
	ldrsb r0, [r1, r0]
	strb r0, [r8]
	movlt r0, #0x2a
	blt _022E005C
	ldrb r2, [sp, #4]
	ldrb r1, [sp, #5]
	ldr r0, [r5]
	mov r2, r2, lsl #4
	and r2, r2, #0x3f
	orr r1, r2, r1, asr #4
	ldrsb r0, [r0, r1]
_022E005C:
	strb r0, [r8, #1]
	cmp r6, #3
	movlt r0, #0x2a
	blt _022E0088
	ldrb r2, [sp, #5]
	ldrb r1, [sp, #6]
	ldr r0, [r5]
	mov r2, r2, lsl #2
	and r2, r2, #0x3f
	orr r1, r2, r1, asr #6
	ldrsb r0, [r0, r1]
_022E0088:
	strb r0, [r8, #2]
	cmp r6, #4
	movlt r0, #0x2a
	blt _022E00A8
	ldrb r0, [sp, #6]
	ldr r1, [r5]
	and r0, r0, #0x3f
	ldrsb r0, [r1, r0]
_022E00A8:
	add sl, sl, sb
	strb r0, [r8, #3]
	cmp sl, r7
	add r8, r8, #4
	bne _022DFFC8
_022E00BC:
	ldr r0, [sp]
	sub r0, r8, r0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022E00CC: .word 0xAAAAAAAB
_022E00D0: .word ov00_02319350
	arm_func_end DWC_Auth_Base64Encode

	arm_func_start DWC_Auth_Base64Decode
DWC_Auth_Base64Decode: ; 0x022E00D4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	tst r1, #3
	mvnne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	mov r5, #0
	mov ip, r5
	cmp r1, #0
	bls _022E010C
_022E00F4:
	ldrsb r4, [r0, ip]
	add ip, ip, #1
	cmp r4, #0x2a
	addne r5, r5, #6
	cmp ip, r1
	blo _022E00F4
_022E010C:
	mov ip, r5, asr #2
	add ip, r5, ip, lsr #29
	mov ip, ip, asr #3
	cmp r2, #0
	moveq r0, ip
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r3, ip
	mvnlo r0, #0
	ldmloia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r1, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r1, r2
_022E0140:
	mov r7, #0
	add r6, sp, #0
	mov r3, r7
	mov r4, #0x3f
	mov lr, #0x3e
_022E0154:
	ldrsb r5, [r0, r7]
	cmp r5, #0x41
	blt _022E0170
	cmp r5, #0x5a
	suble r5, r5, #0x41
	strleb r5, [r6]
	ble _022E01B8
_022E0170:
	cmp r5, #0x61
	blt _022E0188
	cmp r5, #0x7a
	suble r5, r5, #0x47
	strleb r5, [r6]
	ble _022E01B8
_022E0188:
	cmp r5, #0x30
	blt _022E01A0
	cmp r5, #0x39
	addle r5, r5, #4
	strleb r5, [r6]
	ble _022E01B8
_022E01A0:
	cmp r5, #0x2e
	streqb lr, [r6]
	beq _022E01B8
	cmp r5, #0x2d
	streqb r4, [r6]
	strneb r3, [r6]
_022E01B8:
	add r7, r7, #1
	cmp r7, #4
	add r6, r6, #1
	blt _022E0154
	ldrsb r4, [sp, #1]
	ldrsb lr, [sp]
	add r3, r1, #1
	mov r4, r4, asr #4
	orr r4, r4, lr, lsl #2
	sub r3, r3, r2
	strb r4, [r1]
	cmp r3, ip
	add r0, r0, #4
	bge _022E0234
	ldrsb lr, [sp, #2]
	ldrsb r4, [sp, #1]
	add r3, r1, #2
	mov lr, lr, asr #2
	orr r4, lr, r4, lsl #4
	sub r3, r3, r2
	strb r4, [r1, #1]
	cmp r3, ip
	bge _022E0234
	ldrsb lr, [sp, #2]
	ldrsb r3, [sp, #3]
	orr r3, r3, lr, lsl #6
	strb r3, [r1, #2]
	add r1, r1, #3
	sub r3, r1, r2
	cmp r3, ip
	blt _022E0140
_022E0234:
	mov r0, r3
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end DWC_Auth_Base64Decode
