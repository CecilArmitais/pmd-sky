	.include "asm/macros.inc"
	.include "include/cpsif.inc"

	.text

	arm_func_start WCMi_InitCpsif
WCMi_InitCpsif: ; 0x022D705C
	stmdb sp!, {r3, lr}
	ldr r1, _022D7094 ; =ov00_02326C50
	ldrb r0, [r1]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #1
	strb r0, [r1]
	mov r2, #0
	str r2, [r1, #0x24]
	str r2, [r1, #8]
	ldr r0, _022D7098 ; =ov00_02326C5C
	str r2, [r1, #4]
	bl OS_InitMutex
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D7094: .word ov00_02326C50
_022D7098: .word ov00_02326C5C
	arm_func_end WCMi_InitCpsif

	arm_func_start WCMi_CpsifRecvCallback
WCMi_CpsifRecvCallback: ; 0x022D709C
	stmdb sp!, {r3, lr}
	ldr r1, _022D70CC ; =ov00_02326C50
	mov r2, r0
	ldr ip, [r1, #0x28]
	cmp ip, #0
	ldmeqia sp!, {r3, pc}
	ldrh r3, [r2, #6]
	add r0, r2, #0x1e
	add r1, r2, #0x18
	add r2, r2, #0x2c
	blx ip
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D70CC: .word ov00_02326C50
	arm_func_end WCMi_CpsifRecvCallback

	arm_func_start WCMi_CpsifSendNullPacket
WCMi_CpsifSendNullPacket: ; 0x022D70D0
	stmdb sp!, {r4, lr}
	bl WCMi_GetSystemWork
	movs r4, r0
	ldmeqia sp!, {r4, pc}
	add r0, r4, #0x2000
	ldr r1, [r0, #0x260]
	cmp r1, #9
	ldmneia sp!, {r4, pc}
	ldrb r0, [r0, #0x26b]
	cmp r0, #1
	ldmeqia sp!, {r4, pc}
	ldr r0, _022D7138 ; =ov00_02326C5C
	bl WcmCpsifTryLockMutexInIRQ
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
	add r1, r4, #0x144
	ldr r0, _022D713C ; =WcmCpsifKACallback
	add r1, r1, #0x2000
	add r2, r4, #0xf00
	mov r3, #0
	bl WM_SetDCFData
	cmp r0, #2
	ldmeqia sp!, {r4, pc}
	ldr r0, _022D7138 ; =ov00_02326C5C
	bl WcmCpsifUnlockMutexInIRQ
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D7138: .word ov00_02326C5C
_022D713C: .word WcmCpsifKACallback
	arm_func_end WCMi_CpsifSendNullPacket

	arm_func_start WCM_GetApMacAddress
WCM_GetApMacAddress: ; 0x022D7140
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, #0
	bl WCMi_GetSystemWork
	mov r4, r0
	bl OS_DisableInterrupts
	cmp r4, #0
	beq _022D7178
	add r1, r4, #0x2000
	ldr r2, [r1, #0x260]
	cmp r2, #9
	ldreqb r1, [r1, #0x26b]
	cmpeq r1, #0
	addeq r1, r4, #0x144
	addeq r5, r1, #0x2000
_022D7178:
	bl OS_RestoreInterrupts
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end WCM_GetApMacAddress

	arm_func_start WCM_GetApEssid
WCM_GetApEssid: ; 0x022D7184
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, #0
	mov r5, r0
	mov r4, r7
	bl WCMi_GetSystemWork
	mov r6, r0
	bl OS_DisableInterrupts
	cmp r6, #0
	beq _022D71D0
	add r1, r6, #0x2000
	ldr r2, [r1, #0x260]
	cmp r2, #9
	ldreqb r1, [r1, #0x26b]
	cmpeq r1, #0
	bne _022D71D0
	add r1, r6, #0x2100
	ldrh r4, [r1, #0x4a]
	add r1, r6, #0x14c
	add r7, r1, #0x2000
_022D71D0:
	bl OS_RestoreInterrupts
	cmp r5, #0
	strneh r4, [r5]
	mov r0, r7
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end WCM_GetApEssid

	arm_func_start WCM_SetRecvDCFCallback
WCM_SetRecvDCFCallback: ; 0x022D71E4
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_DisableInterrupts
	ldr r1, _022D7200 ; =ov00_02326C50
	str r4, [r1, #0x28]
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D7200: .word ov00_02326C50
	arm_func_end WCM_SetRecvDCFCallback

	arm_func_start WCM_SendDCFDataEx
WCM_SendDCFDataEx: ; 0x022D7204
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r4, r0
	mov sb, r1
	mov r8, r2
	mov r6, r3
	bl OS_DisableInterrupts
	mov r5, r0
	bl WCMi_GetSystemWork
	cmp r0, #0
	bne _022D723C
	mov r0, r5
	bl OS_RestoreInterrupts
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022D723C:
	ldr r0, _022D737C ; =ov00_02326C5C
	bl OS_LockMutex
	bl WCMi_GetSystemWork
	movs r7, r0
	bne _022D7268
	ldr r0, _022D737C ; =ov00_02326C5C
	bl OS_UnlockMutex
	mov r0, r5
	bl OS_RestoreInterrupts
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022D7268:
	add r0, r7, #0x2000
	ldr r1, [r0, #0x260]
	cmp r1, #9
	bne _022D7284
	ldrb r0, [r0, #0x26b]
	cmp r0, #1
	bne _022D729C
_022D7284:
	ldr r0, _022D737C ; =ov00_02326C5C
	bl OS_UnlockMutex
	mov r0, r5
	bl OS_RestoreInterrupts
	mvn r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022D729C:
	mov r0, sb
	mov r2, r8
	add r1, r7, #0xf00
	bl MI_CpuCopy8
	ldr r2, [sp, #0x20]
	cmp r2, #0
	ble _022D72C8
	add r1, r7, #0xf00
	mov r0, r6
	add r1, r1, r8
	bl MI_CpuCopy8
_022D72C8:
	ldr r1, [sp, #0x20]
	ldr r0, _022D7380 ; =WcmCpsifWmCallback
	add r6, r8, r1
	mov r3, r6, lsl #0x10
	mov r1, r4
	add r2, r7, #0xf00
	mov r3, r3, lsr #0x10
	bl WM_SetDCFData
	cmp r0, #8
	addls pc, pc, r0, lsl #2
	b _022D7318
_022D72F4: ; jump table
	b _022D7318 ; case 0
	b _022D7318 ; case 1
	b _022D7330 ; case 2
	b _022D7318 ; case 3
	b _022D7318 ; case 4
	b _022D7318 ; case 5
	b _022D7318 ; case 6
	b _022D7318 ; case 7
	b _022D7318 ; case 8
_022D7318:
	ldr r0, _022D737C ; =ov00_02326C5C
	bl OS_UnlockMutex
	mov r0, r5
	bl OS_RestoreInterrupts
	mvn r0, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022D7330:
	ldr r0, _022D7384 ; =ov00_02326C54
	bl OS_SleepThread
	ldr r0, _022D7388 ; =ov00_02326C50
	ldr r0, [r0, #0x24]
	cmp r0, #0
	beq _022D7364
	cmp r0, #1
	ldr r0, _022D737C ; =ov00_02326C5C
	bl OS_UnlockMutex
	mov r0, r5
	bl OS_RestoreInterrupts
	mvn r0, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022D7364:
	ldr r0, _022D737C ; =ov00_02326C5C
	bl OS_UnlockMutex
	mov r0, r5
	bl OS_RestoreInterrupts
	mov r0, r6
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022D737C: .word ov00_02326C5C
_022D7380: .word WcmCpsifWmCallback
_022D7384: .word ov00_02326C54
_022D7388: .word ov00_02326C50
	arm_func_end WCM_SendDCFDataEx

	arm_func_start WcmCpsifWmCallback
WcmCpsifWmCallback: ; 0x022D738C
	stmdb sp!, {r3, lr}
	ldrh r1, [r0]
	cmp r1, #0x12
	ldmneia sp!, {r3, pc}
	ldrh r2, [r0, #2]
	ldr r1, _022D73C4 ; =ov00_02326C50
	str r2, [r1, #0x24]
	ldrh r0, [r0, #2]
	cmp r0, #0
	bne _022D73B8
	bl WCMi_ResetKeepAliveAlarm
_022D73B8:
	ldr r0, _022D73C8 ; =ov00_02326C54
	bl OS_WakeupThread
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D73C4: .word ov00_02326C50
_022D73C8: .word ov00_02326C54
	arm_func_end WcmCpsifWmCallback

	arm_func_start WcmCpsifKACallback
WcmCpsifKACallback: ; 0x022D73CC
	ldr ip, _022D73D8 ; =WcmCpsifUnlockMutexInIRQ
	ldr r0, _022D73DC ; =ov00_02326C5C
	bx ip
	.align 2, 0
_022D73D8: .word WcmCpsifUnlockMutexInIRQ
_022D73DC: .word ov00_02326C5C
	arm_func_end WcmCpsifKACallback

	arm_func_start WcmCpsifTryLockMutexInIRQ
WcmCpsifTryLockMutexInIRQ: ; 0x022D73E0
	ldr r2, [r0, #8]
	cmp r2, #0
	bne _022D7408
	ldr r1, _022D742C ; =HardwareInterrupt
	str r1, [r0, #8]
	ldr r1, [r0, #0xc]
	add r1, r1, #1
	str r1, [r0, #0xc]
	mov r0, #1
	bx lr
_022D7408:
	ldr r1, _022D742C ; =HardwareInterrupt
	cmp r2, r1
	movne r0, #0
	bxne lr
	ldr r1, [r0, #0xc]
	add r1, r1, #1
	str r1, [r0, #0xc]
	mov r0, #1
	bx lr
	.align 2, 0
_022D742C: .word HardwareInterrupt
	arm_func_end WcmCpsifTryLockMutexInIRQ

	arm_func_start WcmCpsifUnlockMutexInIRQ
WcmCpsifUnlockMutexInIRQ: ; 0x022D7430
	stmdb sp!, {r3, lr}
	ldr r2, [r0, #8]
	ldr r1, _022D7464 ; =HardwareInterrupt
	cmp r2, r1
	ldmneia sp!, {r3, pc}
	ldr r1, [r0, #0xc]
	subs r1, r1, #1
	str r1, [r0, #0xc]
	ldmneia sp!, {r3, pc}
	mov r1, #0
	str r1, [r0, #8]
	bl OS_WakeupThread
	ldmia sp!, {r3, pc}
	.align 2, 0
_022D7464: .word HardwareInterrupt
	arm_func_end WcmCpsifUnlockMutexInIRQ

