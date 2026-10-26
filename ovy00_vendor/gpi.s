	.include "asm/macros.inc"
	.include "include/gpi.inc"

	.text

	arm_func_start gpiInitialize
gpiInitialize: ; 0x022FFC5C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r4, #0
	str r4, [r7]
	ldr r0, _022FFD84 ; =0x00000634
	mov r6, r1
	mov r5, r2
	mov r4, r3
	bl gsimalloc
	str r0, [sp]
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r2, _022FFD84 ; =0x00000634
	mov r1, #0
	bl memset
	ldr r0, [sp]
	mov r3, #0
	strb r3, [r0]
	ldr r0, [sp]
	mov r2, #1
	str r3, [r0, #0x5b8]
	ldr r1, [sp]
	add r0, sp, #0
	str r2, [r1, #0x100]
	ldr r1, [sp]
	str r3, [r1, #0x104]
	ldr r1, [sp]
	str r3, [r1, #0x108]
	ldr r1, [sp]
	str r3, [r1, #0x10c]
	ldr r1, [sp]
	str r6, [r1, #0x608]
	ldr r1, [sp]
	str r5, [r1, #0x60c]
	ldr r1, [sp]
	str r4, [r1, #0x1a4]
	bl gpiInitProfiles
	cmp r0, #0
	bne _022FFD14
	ldr r0, [sp]
	bl gsifree
	mov r0, #0
	str r0, [sp]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FFD14:
	ldr r0, [sp]
	mov r2, #0
	str r2, [r0, #0x5c0]
	mov r1, r2
_022FFD24:
	ldr r0, [sp]
	add r0, r0, r2, lsl #3
	str r1, [r0, #0x1a8]
	ldr r0, [sp]
	add r0, r0, r2, lsl #3
	add r2, r2, #1
	str r1, [r0, #0x1ac]
	cmp r2, #9
	blt _022FFD24
	add r0, sp, #0
	bl gpiReset
	movs r4, r0
	beq _022FFD68
	add r0, sp, #0
	bl gpiDestroy
	mov r0, r4
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FFD68:
	bl SocketStartUp_Ghi
	bl current_time
	bl srand
	ldr r1, [sp]
	mov r0, #0
	str r1, [r7]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022FFD84: .word 0x00000634
	arm_func_end gpiInitialize

	arm_func_start gpiDestroy
gpiDestroy: ; 0x022FFD88
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r1, #1
	ldr r4, [r5]
	bl gpiDisconnect
	bl gsUdpEngineIsInitialized
	cmp r0, #0
	beq _022FFDCC
	add r0, r4, #0x220
	bl gsUdpEngineRemoveMsgHandler
	bl gsUdpEngineNoMoreMsgHandlers
	cmp r0, #0
	beq _022FFDCC
	bl gsUdpEngineNoApp
	cmp r0, #0
	beq _022FFDCC
	bl gsUdpEngineShutdown
_022FFDCC:
	mov r0, r5
	bl gpiStatusInfoKeysDestroy
	ldr r0, [r4, #0x5c8]
	bl TableFree
	mov r0, r4
	bl gsifree
	mov r0, #0
	str r0, [r5]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gpiDestroy

	arm_func_start gpiResetProfile
gpiResetProfile: ; 0x022FFDF0
	mov r0, #0
	str r0, [r1, #8]
	str r0, [r1, #0xc]
	str r0, [r1, #0x14]
	str r0, [r1, #0x18]
	str r0, [r1, #0x1c]
	mov r0, #1
	bx lr
	arm_func_end gpiResetProfile

	arm_func_start gpiReset
gpiReset: ; 0x022FFE10
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	ldr r0, [r4]
	mov r2, #0
	str r0, [sp]
	strb r2, [r0, #0x110]
	ldr r0, [sp]
	sub r1, r2, #1
	strb r2, [r0, #0x12f]
	ldr r0, [sp]
	strb r2, [r0, #0x144]
	ldr r0, [sp]
	str r1, [r0, #0x1f0]
	ldr r0, [sp]
	str r2, [r0, #0x1f4]
	ldr r0, [sp]
	str r2, [r0, #0x200]
	ldr r0, [sp]
	str r2, [r0, #0x204]
	ldr r0, [sp]
	str r2, [r0, #0x1fc]
	ldr r0, [sp]
	ldr r0, [r0, #0x1f8]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x1f8]
	ldr r0, [sp]
	str r1, [r0, #0x1f8]
	ldr r0, [sp]
	str r1, [r0, #0x20c]
	ldr r0, [sp]
	ldr r0, [r0, #0x208]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x208]
	ldr r0, [sp]
	str r1, [r0, #0x208]
	ldr r0, [sp]
	str r1, [r0, #0x218]
	ldr r0, [sp]
	str r1, [r0, #0x21c]
	ldr r0, [sp]
	str r1, [r0, #0x214]
	ldr r0, [sp]
	ldr r0, [r0, #0x210]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x210]
	ldr r0, [sp]
	str r1, [r0, #0x210]
	ldr r0, [sp]
	str r1, [r0, #0x5e8]
	ldr r0, [sp]
	str r1, [r0, #0x5ec]
	ldr r0, [sp]
	str r1, [r0, #0x5e4]
	ldr r0, [sp]
	ldr r0, [r0, #0x5e0]
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x5e0]
	ldr r0, [sp]
	str r1, [r0, #0x5e0]
	ldr r0, [sp]
	str r1, [r0, #0x5f8]
	ldr r0, [sp]
	str r1, [r0, #0x5fc]
	ldr r0, [sp]
	str r1, [r0, #0x5f4]
	ldr r0, [sp]
	ldr r0, [r0, #0x5f0]
	bl gsifree
	ldr r0, [sp]
	mov r2, #0
	str r2, [r0, #0x5f0]
	ldr r1, [sp]
	mov r0, r4
	str r2, [r1, #0x5f0]
	bl gpiStatusInfoKeysDestroy
	add r0, sp, #0
	bl gpiStatusInfoKeysInit
	movs r5, r0
	beq _022FFF7C
	add r0, sp, #0
	bl gpiDestroy
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
_022FFF7C:
	ldr r0, [sp]
	mov r1, #2
	str r1, [r0, #0x234]
	ldr r0, [sp]
	ldr r1, [r0, #0x5c4]
	cmp r1, #0
	beq _022FFFB0
_022FFF98:
	mov r0, r4
	bl gpiRemoveOperation
	ldr r0, [sp]
	ldr r1, [r0, #0x5c4]
	cmp r1, #0
	bne _022FFF98
_022FFFB0:
	mov r2, #0
	str r2, [r0, #0x5c4]
	ldr r3, [sp]
	ldr r1, _02300028 ; =gpiResetProfile
	mov r0, r4
	str r2, [r3, #0x5d0]
	bl gpiProfileMap
	mov r0, #0
	ldr r1, [sp]
	sub r2, r0, #1
	str r0, [r1, #0x19c]
	ldr r1, [sp]
	str r0, [r1, #0x1a0]
	ldr r1, [sp]
	str r0, [r1, #0x198]
	ldr r1, [sp]
	str r0, [r1, #0x238]
	ldr r1, [sp]
	str r0, [r1, #0x5bc]
	ldr r1, [sp]
	str r0, [r1, #0x5d4]
	ldr r1, [sp]
	str r2, [r1, #0x23c]
	ldr r1, [sp]
	strb r0, [r1, #0x3b8]
	ldr r1, [sp]
	strb r0, [r1, #0x4b8]
	ldr r1, [sp]
	str r0, [r1, #0x630]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02300028: .word gpiResetProfile
	arm_func_end gpiReset

	arm_func_start gpiProcessConnectionManager
gpiProcessConnectionManager: ; 0x0230002C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	mov r1, #0
	mov r4, r0
	str r1, [sp, #8]
	ldr r8, [r4]
	bl current_time
	mov sb, r0
_0230004C:
	mov r0, r4
	add r1, r8, #0x210
	bl gpiAddLocalInfo
	ldr r0, [r8, #0x218]
	mov r1, #1
	cmp r0, #0
	strgt sb, [r8, #0x630]
	ldr r0, _02300384 ; =ov00_0231AD34
	str r1, [sp]
	str r0, [sp, #4]
	ldr r1, [r8, #0x1f0]
	add r3, sp, #8
	mov r0, r4
	add r2, r8, #0x210
	bl gpiSendFromBuffer
	cmp r0, #0
	addne sp, sp, #0x14
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r1, sp, #8
	ldr r0, _02300384 ; =ov00_0231AD34
	str r1, [sp]
	str r0, [sp, #4]
	ldr r1, [r8, #0x1f0]
	add r3, sp, #0xc
	mov r0, r4
	add r2, r8, #0x1f8
	bl gpiRecvToBuffer
	cmp r0, #0
	beq _023000F8
	cmp r0, #3
	addne sp, sp, #0x14
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, _02300388 ; =ov00_0231AD38
	mov r0, r4
	mov r1, #5
	bl gpiSetError
	mov r0, r4
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023000F8:
	ldr r0, [r8, #0x1f8]
	ldr r1, _0230038C ; =ov00_0231AD64
	bl strstr
	movs sl, r0
	beq _023002F0
	ldr fp, _02300390 ; =ov00_0231AD7C
	ldr r5, _02300394 ; =ov00_0231AD94
	mov r6, #0x800
	mov r7, #0
_0230011C:
	str sb, [r8, #0x630]
	strb r7, [sl]
	ldr r0, [r8, #0x1f8]
	sub r1, sl, r0
	str r1, [sp, #0xc]
	ldr r0, [r8, #0x20c]
	cmp r1, r0
	ble _02300180
	ldr r0, [r8, #0x20c]
	cmp r1, #0x800
	movlt r1, r6
	add r0, r0, r1
	str r0, [r8, #0x20c]
	add r1, r0, #1
	ldr r0, [r8, #0x208]
	bl gsirealloc
	cmp r0, #0
	bne _0230017C
	ldr r1, _02300398 ; =ov00_0231AD6C
	mov r0, r4
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230017C:
	str r0, [r8, #0x208]
_02300180:
	ldr r2, [sp, #0xc]
	ldr r0, [r8, #0x208]
	ldr r1, [r8, #0x1f8]
	add r2, r2, #1
	bl memcpy
	ldr r0, [r8, #0x1f8]
	add r1, sl, #7
	ldr r2, [r8, #0x200]
	sub r0, r1, r0
	sub r0, r2, r0
	str r0, [r8, #0x200]
	add r2, r0, #1
	ldr r0, [r8, #0x1f8]
	bl memmove
	ldr sl, [r8, #0x208]
	mov r1, fp
	mov r0, sl
	bl strstr
	cmp r0, #0
	beq _02300210
	add r0, r0, #4
	bl atoi
	mov r2, r0
	mov r0, r4
	add r1, sp, #0x10
	bl gpiFindOperationByID
	cmp r0, #0
	beq _023002DC
	mov r0, r4
	ldr r1, [sp, #0x10]
	ldr r2, [r8, #0x208]
	bl gpiProcessOperation
	cmp r0, #0
	beq _023002DC
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300210:
	mov r1, sl
	mov r0, r4
	mov r2, #1
	bl gpiCheckForError
	cmp r0, #0
	addne sp, sp, #0x14
	movne r0, #4
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr sl, [r8, #0x208]
	ldr r1, _0230039C ; =ov00_0231AD84
	mov r0, sl
	mov r2, #4
	bl strncmp
	cmp r0, #0
	bne _02300268
	mov r1, sl
	mov r0, r4
	bl gpiProcessRecvBuddyMessage
	cmp r0, #0
	beq _023002DC
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300268:
	ldr r1, _023003A0 ; =ov00_0231AD8C
	mov r0, sl
	mov r2, #4
	bl strncmp
	cmp r0, #0
	beq _023002DC
	mov r0, sl
	mov r1, r5
	mov r2, #4
	bl strncmp
	cmp r0, #0
	mov r0, sl
	bne _023002B0
	mov r1, r5
	add r2, r8, #0x610
	mov r3, #0x19
	bl gpiValueForKey
	b _023002DC
_023002B0:
	ldr r1, _023003A4 ; =ov00_0231AD9C
	mov r2, #5
	bl strncmp
	cmp r0, #0
	bne _023002DC
	mov r1, sl
	mov r0, r4
	bl gpiProcessRecvBuddyStatusInfo
	cmp r0, #0
	addne sp, sp, #0x14
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023002DC:
	ldr r0, [r8, #0x1f8]
	ldr r1, _0230038C ; =ov00_0231AD64
	bl strstr
	movs sl, r0
	bne _0230011C
_023002F0:
	ldr r0, [sp, #8]
	cmp r0, #0
	ldrne r0, [r8, #0x1f4]
	cmpne r0, #5
	beq _02300330
	ldr r2, _023003A8 ; =ov00_0231ADA4
	mov r0, r4
	mov r1, #7
	bl gpiSetError
	mov r0, r4
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300330:
	mov r0, r4
	bl gpiOperationsAreBlocking
	movs r5, r0
	beq _02300348
	mov r0, #0xa
	bl msleep
_02300348:
	cmp r5, #0
	bne _0230004C
	ldr r1, [r8, #0x630]
	ldr r0, _023003AC ; =0x0001D4C0
	sub r1, sb, r1
	cmp r1, r0
	bls _02300378
	ldr r2, _023003B0 ; =ov00_0231ADCC
	mov r0, r4
	add r1, r8, #0x210
	bl gpiAppendStringToBuffer
	str sb, [r8, #0x630]
_02300378:
	mov r0, #0
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02300384: .word ov00_0231AD34
_02300388: .word ov00_0231AD38
_0230038C: .word ov00_0231AD64
_02300390: .word ov00_0231AD7C
_02300394: .word ov00_0231AD94
_02300398: .word ov00_0231AD6C
_0230039C: .word ov00_0231AD84
_023003A0: .word ov00_0231AD8C
_023003A4: .word ov00_0231AD9C
_023003A8: .word ov00_0231ADA4
_023003AC: .word 0x0001D4C0
_023003B0: .word ov00_0231ADCC
	arm_func_end gpiProcessConnectionManager
	arm_func_start gpiProcess
gpiProcess: ; 0x023003B4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	ldr r6, [sl]
	mov sb, r1
	ldr r0, [r6, #0x1f4]
	mov r7, #0
	cmp r0, #1
	bne _0230044C
	mov r4, r7
	mov r5, #1
	mov fp, #0xa
_023003E0:
	mov r0, sl
	bl gpiCheckConnect
	movs r7, r0
	bne _02300408
	cmp sb, #0
	beq _02300408
	ldr r0, [r6, #0x1f4]
	cmp r0, #1
	moveq r8, r5
	beq _0230040C
_02300408:
	mov r8, r4
_0230040C:
	cmp r8, #0
	beq _0230041C
	mov r0, fp
	bl msleep
_0230041C:
	cmp r8, #0
	bne _023003E0
	cmp r7, #0
	beq _0230044C
	add r1, sp, #0
	mov r0, sl
	mov r2, #1
	bl gpiFindOperationByID
	cmp r0, #0
	ldrne r0, [sp]
	movne r1, #4
	strne r1, [r0, #0x1c]
_0230044C:
	ldr r0, [r6, #0x1f4]
	cmp r0, #3
	cmpne r0, #2
	cmpne r0, #5
	bne _02300488
	cmp r7, #0
	bne _02300474
	mov r0, sl
	bl gpiProcessConnectionManager
	mov r7, r0
_02300474:
	cmp r7, #0
	bne _02300488
	mov r0, sl
	bl gpiProcessPeers
	mov r7, r0
_02300488:
	cmp r7, #0
	bne _0230049C
	mov r0, sl
	bl gpiProcessSearches
	mov r7, r0
_0230049C:
	ldr r1, [r6, #0x5c4]
	str r1, [sp]
	cmp r1, #0
	beq _023004E8
_023004AC:
	ldr r0, [r1, #0x1c]
	cmp r0, #0
	ldreq r0, [r1, #0x20]
	streq r0, [sp]
	beq _023004DC
	mov r0, sl
	bl gpiFailedOpCallback
	ldr r1, [sp]
	mov r0, sl
	ldr r2, [r1, #0x20]
	str r2, [sp]
	bl gpiRemoveOperation
_023004DC:
	ldr r1, [sp]
	cmp r1, #0
	bne _023004AC
_023004E8:
	mov r0, sl
	mov r1, sb
	bl gpiProcessCallbacks
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r6, #0x5bc]
	cmp r0, #0
	beq _0230051C
	mov r0, sl
	mov r1, #0
	bl gpiDisconnect
	mov r0, sl
	bl gpiReset
_0230051C:
	mov r0, r7
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end gpiProcess
