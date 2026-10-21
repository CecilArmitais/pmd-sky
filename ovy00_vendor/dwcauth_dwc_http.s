	.include "asm/macros.inc"
	.include "include/dwcauth_dwc_http.inc"

	.text

	arm_func_start DWC_Http_Create
DWC_Http_Create: ; 0x022DD0DC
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
	bl DWCi_Http_AllocBuffer
	cmp r0, #0
	bne _022DD198
	add r1, r6, #0x1000
	mov r0, #1
	str r0, [r1, #0x20]
	ldmia sp!, {r4, r5, r6, pc}
_022DD198:
	ldr r1, [r5]
	mov r0, r6
	bl DWCi_Http_SetHostinfo
	cmp r0, #0
	bne _022DD1BC
	add r1, r6, #0x1000
	mov r0, #1
	str r0, [r1, #0x20]
	ldmia sp!, {r4, r5, r6, pc}
_022DD1BC:
	mov r0, r6
	bl DWCi_Http_WriteBasicHeader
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
	arm_func_end DWC_Http_Create

	arm_func_start DWC_Http_FinishHeader
DWC_Http_FinishHeader: ; 0x022DD1F8
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _022DD27C ; =ov00_02318E58
	ldr r2, _022DD280 ; =ov00_02318E64
	mov r4, r0
	bl DWC_Http_Add_HeaderItem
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
	bl DWC_Http_Add_HeaderItem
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
	arm_func_end DWC_Http_FinishHeader

	arm_func_start DWC_Http_StartThread
DWC_Http_StartThread: ; 0x022DD290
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
	ldr r1, _022DD348 ; =DWCi_Http_Thread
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
_022DD348: .word DWCi_Http_Thread
	arm_func_end DWC_Http_StartThread

	arm_func_start DWC_Http_Abort
DWC_Http_Abort: ; 0x022DD34C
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
	arm_func_end DWC_Http_Abort

	arm_func_start DWCi_Http_Yield
DWCi_Http_Yield: ; 0x022DD3A8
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
	bl CPS_SslAddRandomSeed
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
	arm_func_end DWCi_Http_Yield

	arm_func_start DWCi_Http_InitCpsSocket
DWCi_Http_InitCpsSocket: ; 0x022DD420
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
	arm_func_end DWCi_Http_InitCpsSocket

	arm_func_start DWCi_Http_Resolve
DWCi_Http_Resolve: ; 0x022DD478
	ldr ip, _022DD488 ; =CPS_Resolve
	add r0, r0, #0x1000
	ldr r0, [r0, #0x124]
	bx ip
	.align 2, 0
_022DD488: .word CPS_Resolve
	arm_func_end DWCi_Http_Resolve

	arm_func_start DWCi_Http_CheckHeaderReceived
DWCi_Http_CheckHeaderReceived: ; 0x022DD48C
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
	arm_func_end DWCi_Http_CheckHeaderReceived

	arm_func_start DWCi_Http_Thread
DWCi_Http_Thread: ; 0x022DD574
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
	bl DWCi_Http_InitCpsSocket
	mov r0, sl
	bl DWCi_Http_Resolve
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
	ldr r1, _022DD880 ; =DWCi_Http_CPSCallback
	add r0, sl, #0x1000
	str r1, [r5, #0x810]
	ldr r1, [r0, #0x124]
	ldr r0, _022DD884 ; =ov00_02318DF8
	str r1, [r5, #0x800]
	mov r1, #0xc
	str r5, [r4, #0xc]
	bl CPS_SetRootCa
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
	bl DWCi_Http_Yield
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
	ldr r0, _022DD888 ; =ov00_023250C8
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
	bl DWCi_Http_CheckHeaderReceived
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
	bl DWCi_Http_Yield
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
_022DD880: .word DWCi_Http_CPSCallback
_022DD884: .word ov00_02318DF8
_022DD888: .word ov00_023250C8
_022DD88C: .word 0x000082EA
	arm_func_end DWCi_Http_Thread

	arm_func_start DWC_Http_Destroy
DWC_Http_Destroy: ; 0x022DD890
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	add r1, r5, #0x1000
	ldr r4, [r1, #0x14]
	ldmeqia sp!, {r3, r4, r5, pc}
	add r1, r5, #0x238
	add r1, r1, #0x1800
	mov r2, #0x20
	bl DWCi_Http_DestroyResult
	add r1, r5, #0x208
	mov r0, r5
	add r1, r1, #0x1800
	bl DWCi_Http_FreeBuffer
	add r1, r5, #0x1f8
	mov r0, r5
	add r1, r1, #0x1800
	bl DWCi_Http_FreeBuffer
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
	arm_func_end DWC_Http_Destroy

	arm_func_start DWCi_Http_WriteBasicHeader
DWCi_Http_WriteBasicHeader: ; 0x022DD944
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
	bl DWCi_Http_AllocBuffer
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
	arm_func_end DWCi_Http_WriteBasicHeader

	arm_func_start DWC_Http_Add_HeaderItem
DWC_Http_Add_HeaderItem: ; 0x022DDA04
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
	bl DWCi_Http_ReallocBuffer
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
	arm_func_end DWC_Http_Add_HeaderItem

	arm_func_start DWC_Http_Add_PostBase64Item
DWC_Http_Add_PostBase64Item: ; 0x022DDAE0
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
	bl DWCi_Http_ReallocBuffer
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
	arm_func_end DWC_Http_Add_PostBase64Item

	arm_func_start DWC_Http_Add_Body
DWC_Http_Add_Body: ; 0x022DDBEC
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
	bl DWCi_Http_ReallocBuffer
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
	arm_func_end DWC_Http_Add_Body

	arm_func_start DWCi_Http_CPSCallback
DWCi_Http_CPSCallback: ; 0x022DDC74
	tst r0, #0x8000
	bicne r0, r0, #0x8000
	bx lr
	arm_func_end DWCi_Http_CPSCallback

	arm_func_start DWCi_Http_AllocBuffer
DWCi_Http_AllocBuffer: ; 0x022DDC80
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
	arm_func_end DWCi_Http_AllocBuffer

	arm_func_start DWCi_Http_FreeBuffer
DWCi_Http_FreeBuffer: ; 0x022DDCD8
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
	arm_func_end DWCi_Http_FreeBuffer

	arm_func_start DWCi_Http_ReallocBuffer
DWCi_Http_ReallocBuffer: ; 0x022DDD18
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
	arm_func_end DWCi_Http_ReallocBuffer

	arm_func_start DWCi_Http_SetHostinfo
DWCi_Http_SetHostinfo: ; 0x022DDDC0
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
	arm_func_end DWCi_Http_SetHostinfo

	arm_func_start DWCi_Http_AddResult
DWCi_Http_AddResult: ; 0x022DDF14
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
	arm_func_end DWCi_Http_AddResult

	arm_func_start DWC_Http_ParseResult
DWC_Http_ParseResult: ; 0x022DE068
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
	bl DWCi_Http_AddResult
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
	bl DWCi_Http_AddResult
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
	bl DWCi_Http_AddResult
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
	arm_func_end DWC_Http_ParseResult

	arm_func_start DWC_Http_GetResult
DWC_Http_GetResult: ; 0x022DE308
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
	arm_func_end DWC_Http_GetResult

	arm_func_start DWC_Http_GetBase64DecodedResult
DWC_Http_GetBase64DecodedResult: ; 0x022DE360
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r2
	mov r5, r3
	bl DWC_Http_GetResult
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
	arm_func_end DWC_Http_GetBase64DecodedResult

	arm_func_start DWC_Http_GetRawResult
DWC_Http_GetRawResult: ; 0x022DE3B4
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r2
	mov r5, r3
	bl DWC_Http_GetResult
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
	arm_func_end DWC_Http_GetRawResult

	arm_func_start DWCi_Http_DestroyResult
DWCi_Http_DestroyResult: ; 0x022DE3F4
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
	arm_func_end DWCi_Http_DestroyResult

