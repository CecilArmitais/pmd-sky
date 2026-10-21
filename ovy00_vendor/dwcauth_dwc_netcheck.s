	.include "asm/macros.inc"
	.include "include/dwcauth_dwc_netcheck.inc"

	.text

	arm_func_start DWC_Netcheck_Create
DWC_Netcheck_Create: ; 0x022DE47C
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
	bl DWCi_Netcheck_StartThread
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022DE544: .word ov00_02326CD8
_022DE548: .word ov00_023190AC
_022DE54C: .word 0x000011F4
_022DE550: .word 0xFFFE7961
_022DE554: .word ov00_023190C0
_022DE558: .word 0x00001C14
	arm_func_end DWC_Netcheck_Create

	arm_func_start DWC_Netcheck_Destroy
DWC_Netcheck_Destroy: ; 0x022DE55C
	stmdb sp!, {r4, lr}
	ldr r0, _022DE640 ; =ov00_02326CD8
	ldr r1, [r0]
	ldr r0, [r0, #0x14]
	add r1, r1, #0x1000
	cmp r0, #0
	ldr r4, [r1, #0x10c]
	beq _022DE5A0
	bl DWC_Http_Destroy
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
	arm_func_end DWC_Netcheck_Destroy

	arm_func_start DWC_Netcheck_Abort
DWC_Netcheck_Abort: ; 0x022DE654
	stmdb sp!, {r3, lr}
	ldr r0, _022DE6B8 ; =ov00_02326CD8
	ldr r1, [r0]
	cmp r1, #0
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0, #0x14]
	cmp r0, #0
	beq _022DE678
	bl DWC_Http_Abort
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
	arm_func_end DWC_Netcheck_Abort

	arm_func_start DWC_Netcheck_GetError
DWC_Netcheck_GetError: ; 0x022DE6BC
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
	arm_func_end DWC_Netcheck_GetError

	arm_func_start DWC_Netcheck_GetReturnCode
DWC_Netcheck_GetReturnCode: ; 0x022DE6FC
	ldr r0, _022DE710 ; =ov00_02326CD8
	ldr r0, [r0]
	add r0, r0, #0x1000
	ldr r0, [r0, #4]
	bx lr
	.align 2, 0
_022DE710: .word ov00_02326CD8
	arm_func_end DWC_Netcheck_GetReturnCode

	arm_func_start DWCi_Netcheck_StartThread
DWCi_Netcheck_StartThread: ; 0x022DE714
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
	ldr r1, _022DE798 ; =DWCi_Netcheck_Thread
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
_022DE798: .word DWCi_Netcheck_Thread
	arm_func_end DWCi_Netcheck_StartThread

	arm_func_start DWCi_Netcheck_Thread
DWCi_Netcheck_Thread: ; 0x022DE79C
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
	bl DWC_Http_Create
	cmp r0, #0
	beq _022DE864
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #1
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DE864:
	ldr r0, [r5, #0x14]
	bl DWC_Http_FinishHeader
	cmp r0, #0
	beq _022DE88C
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #1
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DE88C:
	ldr r0, _022DF638 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	bl OS_GetThreadPriority
	sub r1, r0, #1
	ldr r0, [r5, #0x14]
	bl DWC_Http_StartThread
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
	bl DWC_Http_Destroy
	mov r0, #3
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DE910:
	mov r1, #0
	bl DWC_Http_ParseResult
	cmp r0, #1
	beq _022DE938
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #2
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DE938:
	ldr r0, [r5, #0x14]
	ldr r1, _022DF63C ; =ov00_02319198
	bl DWC_Http_GetResult
	bl atoi
	mov r6, r0
	ldr r0, _022DF640 ; =_022BCA70
	ldr r0, [r0]
	cmp r0, #0x22
	bne _022DE968
	mov r0, #2
	bl DWCi_Netcheck_SetError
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
	bl DWC_Http_Destroy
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
	bl DWC_Http_Create
	cmp r0, #0
	beq _022DEA3C
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #1
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DEA3C:
	add r0, sp, #0x44
	bl DWC_Auth_GetCalInfoFromNVRAM
	cmp r0, #0
	beq _022DEA68
	ldr r0, _022DF628 ; =ov00_02326CD8
	add r1, sp, #0x44
	ldr r0, [r0, #0x14]
	mov r2, #1
	bl DWC_Auth_SetCalInfoToHttp
	cmp r0, #0
	bne _022DEA80
_022DEA68:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #8
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DEA80:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r1, _022DF654 ; =ov00_023191C4
	ldr r0, [r0, #0x14]
	ldr r2, _022DF658 ; =ov00_023191CC
	mov r3, #7
	bl DWC_Http_Add_PostBase64Item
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
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	beq _022DEAF0
_022DEAD8:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #8
	bl DWCi_Netcheck_SetError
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
	bl DWC_Http_FinishHeader
	cmp r0, #0
	beq _022DEB48
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #1
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DEB48:
	ldr r0, _022DF638 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	bl OS_GetThreadPriority
	ldr r2, _022DF628 ; =ov00_02326CD8
	sub r1, r0, #1
	ldr r0, [r2, #0x14]
	bl DWC_Http_StartThread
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
	bl DWC_Http_Destroy
	mov r0, #3
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DEBD4:
	bl DWC_Http_Destroy
	mov r0, #7
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DEBE4:
	ldr r0, [r5, #0x14]
	add r1, r0, #0x1000
	ldr r1, [r1, #0xa08]
	str r1, [sp, #0x14]
	cmp r1, #0
	bne _022DEC0C
	bl DWC_Http_Destroy
	mov r0, #2
	bl DWCi_Netcheck_SetError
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
	bl DWC_Http_Destroy
	mov r0, #4
	bl DWCi_Netcheck_SetError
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
	bl DWC_Http_Destroy
	mov r0, #0xa
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DEC94:
	ldr r0, [r5, #0x14]
	bl DWC_Http_Destroy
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
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DED18:
	bl DWC_Auth_Join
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
	bl DWCi_Netcheck_SetError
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
	bl DWCi_Netcheck_SetError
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
	bl DWCi_Netcheck_SetError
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
	bl DWC_Http_Create
	cmp r0, #0
	beq _022DEE70
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #1
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DEE70:
	add r0, sp, #0x44
	bl DWC_Auth_GetCalInfoFromNVRAM
	cmp r0, #0
	beq _022DEE98
	ldr r0, [r5, #0x14]
	add r1, sp, #0x44
	mov r2, #1
	bl DWC_Auth_SetCalInfoToHttp
	cmp r0, #0
	bne _022DEEB0
_022DEE98:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #8
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DEEB0:
	ldr r0, [r5, #0x14]
	ldr r1, _022DF654 ; =ov00_023191C4
	ldr r2, _022DF670 ; =ov00_023191E4
	mov r3, #5
	bl DWC_Http_Add_PostBase64Item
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
	bl DWC_Http_Add_PostBase64Item
	cmp r0, #0
	beq _022DEF14
_022DEEFC:
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #8
	bl DWCi_Netcheck_SetError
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
	bl DWC_Http_FinishHeader
	cmp r0, #0
	beq _022DEF64
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #1
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DEF64:
	ldr r0, _022DF638 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	bl OS_GetThreadPriority
	sub r1, r0, #1
	ldr r0, [r5, #0x14]
	bl DWC_Http_StartThread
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
	bl DWC_Http_Destroy
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r1, [r0, #0xc]
	cmp r1, #1
	bne _022DEFF4
	ldr r0, [r0]
	mov r2, #0
	add r1, r0, #0x1000
	mov r0, #0xb
	str r2, [r1, #4]
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DEFF4:
	mov r0, #3
	bl DWCi_Netcheck_SetError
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
	bl DWC_Http_Destroy
	mov r0, #3
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF02C:
	mov r1, #0
	bl DWC_Http_ParseResult
	cmp r0, #1
	beq _022DF054
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #2
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF054:
	ldr r0, [r5, #0x14]
	ldr r1, _022DF63C ; =ov00_02319198
	bl DWC_Http_GetResult
	bl atoi
	mov r6, r0
	ldr r0, _022DF640 ; =_022BCA70
	ldr r0, [r0]
	cmp r0, #0x22
	bne _022DF090
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #2
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF090:
	cmp r6, #0xc8
	beq _022DF0E4
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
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
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF0D8:
	mov r0, #2
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF0E4:
	ldr r0, [r5, #0x14]
	ldr r1, _022DF67C ; =ov00_023191F4
	add r2, sp, #0x2c
	mov r3, #4
	bl DWC_Http_GetBase64DecodedResult
	cmp r0, #0
	bgt _022DF118
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #9
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF118:
	add r0, sp, #0x2c
	bl atoi
	ldr r1, _022DF640 ; =_022BCA70
	ldr r1, [r1]
	cmp r1, #0x22
	bne _022DF148
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #9
	bl DWCi_Netcheck_SetError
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
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF178:
	cmp r0, #0x64
	blt _022DF198
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #6
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF198:
	mov r2, #0
	ldr r0, [r5, #0x14]
	ldr r1, _022DF680 ; =ov00_02319200
	mov r3, r2
	bl DWC_Http_GetBase64DecodedResult
	str r0, [sp, #0x10]
	cmp r0, #0
	bgt _022DF1D0
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #9
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF1D0:
	mov r2, #0
	ldr r0, [r5, #0x14]
	ldr r1, _022DF684 ; =ov00_02319204
	mov r3, r2
	bl DWC_Http_GetBase64DecodedResult
	str r0, [sp, #0xc]
	cmp r0, #0
	bgt _022DF208
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #9
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF208:
	mov r2, #0
	ldr r0, [r5, #0x14]
	ldr r1, _022DF688 ; =ov00_0231920C
	mov r3, r2
	bl DWC_Http_GetBase64DecodedResult
	ldr r1, [sp, #0x10]
	mov r6, r0
	ldr r0, _022DF68C ; =ov00_0231914C
	add r1, r1, #1
	blx r7
	movs sb, r0
	bne _022DF250
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #4
	bl DWCi_Netcheck_SetError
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
	bl DWC_Http_Destroy
	mov r0, #4
	bl DWCi_Netcheck_SetError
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
	bl DWC_Http_Destroy
	mov r0, #4
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF2B4:
	ldr r0, [sp, #0x10]
	ldr r1, _022DF680 ; =ov00_02319200
	add r3, r0, #1
	ldr r0, [r5, #0x14]
	mov r2, sb
	bl DWC_Http_GetBase64DecodedResult
	cmp r0, #0
	bge _022DF2EC
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #9
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF2EC:
	ldr r1, [sp, #0xc]
	mov r2, fp
	add r3, r1, #1
	mov r1, #0
	strb r1, [sb, r0]
	ldr r0, [r5, #0x14]
	ldr r1, _022DF684 ; =ov00_02319204
	bl DWC_Http_GetBase64DecodedResult
	cmp r0, #0
	bge _022DF32C
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #9
	bl DWCi_Netcheck_SetError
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
	bl DWC_Http_GetBase64DecodedResult
	cmp r0, #0
	bge _022DF378
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #9
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF378:
	mov r1, #0
	strb r1, [sl, r0]
	mov r0, sl
	bl atoi
	ldr r1, _022DF640 ; =_022BCA70
	ldr r1, [r1]
	cmp r1, #0x22
	bne _022DF3B0
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #9
	bl DWCi_Netcheck_SetError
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
	bl DWC_Http_Destroy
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
	bl DWC_Http_Create
	cmp r0, #0
	beq _022DF430
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #1
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF430:
	ldr r0, [r5, #0x14]
	mov r1, fp
	bl DWC_Http_Add_Body
	cmp r0, #0
	beq _022DF45C
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #8
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF45C:
	ldr r0, [r5, #0x14]
	bl DWC_Http_FinishHeader
	cmp r0, #0
	beq _022DF484
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #1
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF484:
	ldr r0, _022DF638 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	bl OS_GetThreadPriority
	sub r1, r0, #1
	ldr r0, [r5, #0x14]
	bl DWC_Http_StartThread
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
	bl DWC_Http_Destroy
	mov r0, #3
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF508:
	mov r1, #1
	bl DWC_Http_ParseResult
	cmp r0, #1
	beq _022DF530
	ldr r0, _022DF628 ; =ov00_02326CD8
	ldr r0, [r0, #0x14]
	bl DWC_Http_Destroy
	mov r0, #2
	bl DWCi_Netcheck_SetError
	b _022DF5D4
_022DF530:
	ldr r0, [r5, #0x14]
	add r1, r0, #0x1000
	ldr r6, [r1, #0xa08]
	cmp r6, #0
	bne _022DF554
	bl DWC_Http_Destroy
	mov r0, #2
	bl DWCi_Netcheck_SetError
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
	bl DWC_Http_Destroy
	mov r0, #4
	bl DWCi_Netcheck_SetError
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
	bl DWC_Http_Destroy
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
_022DF640: .word _022BCA70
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
	arm_func_end DWCi_Netcheck_Thread

	arm_func_start DWCi_Netcheck_SetError
DWCi_Netcheck_SetError: ; 0x022DF6B0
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
	arm_func_end DWCi_Netcheck_SetError

