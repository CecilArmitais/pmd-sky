	.include "asm/macros.inc"
	.include "asm/include/os_os_thread.inc"

	.text

	arm_func_start OSi_InsertLinkToQueue
OSi_InsertLinkToQueue: ; 0x037FBCEC
	ldr ip, [r0]
	b _037FBD00
_037FBCF4:
	cmp ip, r1
	bxeq lr
	ldr ip, [ip, #0x64]
_037FBD00:
	cmp ip, #0
	beq _037FBD18
	ldr r3, [ip, #0x54]
	ldr r2, [r1, #0x54]
	cmp r3, r2
	bls _037FBCF4
_037FBD18:
	cmp ip, #0
	bne _037FBD44
	ldr r2, [r0, #4]
	cmp r2, #0
	streq r1, [r0]
	strne r1, [r2, #0x64]
	str r2, [r1, #0x60]
	mov r2, #0
	str r2, [r1, #0x64]
	str r1, [r0, #4]
	bx lr
_037FBD44:
	ldr r2, [ip, #0x60]
	cmp r2, #0
	streq r1, [r0]
	strne r1, [r2, #0x64]
	str r2, [r1, #0x60]
	str ip, [r1, #0x64]
	str r1, [ip, #0x60]
	bx lr
	arm_func_end OSi_InsertLinkToQueue

	arm_func_start OSi_RemoveSpecifiedLinkFromQueue
OSi_RemoveSpecifiedLinkFromQueue: ; 0x037FBD64
	stmdb sp!, {r3, lr}
	ldr lr, [r0]
	mov r2, lr
	b _037FBDA8
_037FBD74:
	ldr r3, [r2, #0x64]
	cmp r2, r1
	bne _037FBDA4
	ldr ip, [r2, #0x60]
	cmp lr, r2
	streq r3, [r0]
	strne r3, [ip, #0x64]
	ldr r1, [r0, #4]
	cmp r1, r2
	streq ip, [r0, #4]
	strne ip, [r3, #0x60]
	b _037FBDB0
_037FBDA4:
	mov r2, r3
_037FBDA8:
	cmp r2, #0
	bne _037FBD74
_037FBDB0:
	mov r0, r2
	ldmia sp!, {r3, lr}
	bx lr
	arm_func_end OSi_RemoveSpecifiedLinkFromQueue

	arm_func_start OSi_RemoveMutexLinkFromQueue
OSi_RemoveMutexLinkFromQueue: ; 0x037FBDBC
	ldr r2, [r0]
	cmp r2, #0
	beq _037FBDE4
	ldr r1, [r2, #0x10]
	str r1, [r0]
	cmp r1, #0
	movne r0, #0
	strne r0, [r1, #0x14]
	moveq r1, #0
	streq r1, [r0, #4]
_037FBDE4:
	mov r0, r2
	bx lr
	arm_func_end OSi_RemoveMutexLinkFromQueue

	arm_func_start OSi_InsertThreadToList
OSi_InsertThreadToList: ; 0x037FBDEC
	stmdb sp!, {r3, lr}
	ldr r1, _037FBE48 ; =_03807680
	mov ip, #0
	ldr lr, [r1, #0x2c]
	mov r3, lr
	b _037FBE0C
_037FBE04:
	mov ip, r3
	ldr r3, [r3, #0x4c]
_037FBE0C:
	cmp r3, #0
	beq _037FBE24
	ldr r2, [r3, #0x54]
	ldr r1, [r0, #0x54]
	cmp r2, r1
	blo _037FBE04
_037FBE24:
	cmp ip, #0
	ldreq r1, _037FBE48 ; =_03807680
	streq lr, [r0, #0x4c]
	streq r0, [r1, #0x2c]
	ldrne r1, [ip, #0x4c]
	strne r1, [r0, #0x4c]
	strne r0, [ip, #0x4c]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FBE48: .word _03807680
	arm_func_end OSi_InsertThreadToList

	arm_func_start OSi_RemoveThreadFromList
OSi_RemoveThreadFromList: ; 0x037FBE4C
	ldr r1, _037FBE8C ; =_03807680
	mov r2, #0
	ldr r1, [r1, #0x2c]
	b _037FBE64
_037FBE5C:
	mov r2, r1
	ldr r1, [r1, #0x4c]
_037FBE64:
	cmp r1, #0
	cmpne r1, r0
	bne _037FBE5C
	cmp r2, #0
	ldreq r1, [r0, #0x4c]
	ldreq r0, _037FBE8C ; =_03807680
	streq r1, [r0, #0x2c]
	ldrne r0, [r0, #0x4c]
	strne r0, [r2, #0x4c]
	bx lr
	.align 2, 0
_037FBE8C: .word _03807680
	arm_func_end OSi_RemoveThreadFromList

	arm_func_start OSi_RescheduleThread
OSi_RescheduleThread: ; 0x037FBE90
	stmdb sp!, {r4, r5, r6, lr}
	ldr r0, _037FBF5C ; =_03807680
	ldr r1, [r0, #4]
	cmp r1, #0
	bne _037FBF54
	ldrh r0, [r0, #0x26]
	ldr r4, _037FBF60 ; =OSi_ThreadInfo
	cmp r0, #0
	bne _037FBEC0
	bl OS_GetProcMode
	cmp r0, #0x12
	bne _037FBECC
_037FBEC0:
	mov r0, #1
	strh r0, [r4]
	b _037FBF54
_037FBECC:
	ldr r0, _037FBF5C ; =_03807680
	ldr r0, [r0, #8]
	ldr r6, [r0]
	bl OS_SelectThread
	mov r5, r0
	cmp r6, r5
	cmpne r5, #0
	beq _037FBF54
	ldr r0, [r6, #0x48]
	cmp r0, #2
	beq _037FBF08
	mov r0, r6
	bl OS_SaveContext
	cmp r0, #0
	bne _037FBF54
_037FBF08:
	ldr r0, _037FBF5C ; =_03807680
	ldr r2, [r0]
	cmp r2, #0
	beq _037FBF28
	mov r0, r6
	mov r1, r5
	mov lr, pc
	bx r2
_037FBF28:
	ldr r2, [r4, #0xc]
	cmp r2, #0
	beq _037FBF44
	mov r0, r6
	mov r1, r5
	mov lr, pc
	bx r2
_037FBF44:
	ldr r1, _037FBF5C ; =_03807680
	mov r0, r5
	str r5, [r1, #0x28]
	bl OS_LoadContext
_037FBF54:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_037FBF5C: .word _03807680
_037FBF60: .word OSi_ThreadInfo
	arm_func_end OSi_RescheduleThread

	arm_func_start OS_InitThread
OS_InitThread: ; 0x037FBF64
	stmdb sp!, {r3, lr}
	ldr r0, _037FC028 ; =_03807680
	ldr r1, [r0, #0xc]
	cmp r1, #0
	bne _037FC020
	ldr r1, _037FC02C ; =_038076A8
	mov r2, #1
	str r2, [r0, #0xc]
	str r1, [r0, #8]
	mov r1, #0x10
	str r1, [r0, #0x12c]
	mov r3, #0
	str r3, [r0, #0x128]
	str r2, [r0, #0x120]
	str r3, [r0, #0x124]
	ldr r2, _037FC030 ; =0x00000400
	ldr r1, _037FC034 ; =_03807758
	str r3, [r0, #0x130]
	str r1, [r0, #0x2c]
	str r1, [r0, #0x28]
	cmp r2, #0
	ldrle r0, _037FC038 ; =NitroSpMain
	ldrgt r1, _037FC03C ; =0x00000400
	ldrgt r0, _037FC040 ; =0x0380FF80
	subgt r0, r0, r1
	sub ip, r0, r2
	ldr r2, _037FC03C ; =0x00000400
	ldr r0, _037FC040 ; =0x0380FF80
	ldr r1, _037FC028 ; =_03807680
	sub r3, r0, r2
	str r3, [r1, #0x150]
	str ip, [r1, #0x14c]
	mov r0, #0
	ldr r2, _037FC044 ; =0xD73BFDF7
	str r0, [r1, #0x154]
	str r2, [r3, #-4]
	ldr r2, [r1, #0x14c]
	ldr ip, _037FC048 ; =0xFBDD37BB
	ldr r3, _037FC04C ; =OSi_ThreadInfo
	str ip, [r2]
	str r0, [r1, #0x15c]
	str r0, [r1, #0x158]
	strh r0, [r1, #0x24]
	ldr r2, _037FC050 ; =0x027FFFA4
	strh r0, [r1, #0x26]
	str r3, [r2]
	bl OS_SetSwitchThreadCallback
_037FC020:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FC028: .word _03807680
_037FC02C: .word _038076A8
_037FC030: .word 0x00000400
_037FC034: .word _03807758
_037FC038: .word NitroSpMain
_037FC03C: .word 0x00000400
_037FC040: .word 0x0380FF80
_037FC044: .word 0xD73BFDF7
_037FC048: .word 0xFBDD37BB
_037FC04C: .word OSi_ThreadInfo
_037FC050: .word 0x027FFFA4
	arm_func_end OS_InitThread

	arm_func_start OS_CreateThread
OS_CreateThread: ; 0x037FC054
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	mov r5, r1
	mov r7, r2
	mov r6, r3
	bl OS_DisableInterrupts
	ldr r1, _037FC14C ; =_03807680
	ldr r2, [sp, #0x1c]
	ldr r3, [r1, #0x20]
	mov r4, r0
	add r0, r3, #1
	str r0, [r1, #0x20]
	str r2, [r8, #0x54]
	str r0, [r8, #0x50]
	mov r1, #0
	str r1, [r8, #0x48]
	mov r0, r8
	str r1, [r8, #0x58]
	bl OSi_InsertThreadToList
	ldr r0, [sp, #0x18]
	mov r1, r5
	str r6, [r8, #0x78]
	sub r5, r6, r0
	sub r2, r6, #4
	str r5, [r8, #0x74]
	mov ip, #0
	str ip, [r8, #0x7c]
	ldr r6, _037FC150 ; =0xD73BFDF7
	ldr r0, [r8, #0x78]
	ldr r3, _037FC154 ; =0xFBDD37BB
	str r6, [r0, #-4]
	ldr r0, [r8, #0x74]
	str r3, [r0]
	str ip, [r8, #0x84]
	mov r0, r8
	str ip, [r8, #0x80]
	bl OS_InitContext
	ldr r2, _037FC158 ; =OS_ExitThread
	str r7, [r8, #4]
	str r2, [r8, #0x3c]
	ldr r2, [sp, #0x18]
	add r1, r5, #4
	mov r0, #0
	sub r2, r2, #8
	bl MIi_CpuClear32
	mov r0, #0
	str r0, [r8, #0x68]
	str r0, [r8, #0x6c]
	str r0, [r8, #0x70]
	str r0, [r8, #0x98]
	str r0, [r8, #0x5c]
	str r0, [r8, #0x64]
	str r0, [r8, #0x60]
	add r1, r8, #0x88
	mov r2, #0xc
	bl MIi_CpuClear32
	mov r1, #0
	mov r0, r4
	str r1, [r8, #0x94]
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_037FC14C: .word _03807680
_037FC150: .word 0xD73BFDF7
_037FC154: .word 0xFBDD37BB
_037FC158: .word OS_ExitThread
	arm_func_end OS_CreateThread

	arm_func_start OS_ExitThread
OS_ExitThread: ; 0x037FC15C
	stmdb sp!, {r3, lr}
	bl OS_DisableInterrupts
	ldr r0, _037FC17C ; =_03807680
	mov r1, #0
	ldr r0, [r0, #0x28]
	bl OSi_ExitThread_ArgSpecified
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FC17C: .word _03807680
	arm_func_end OS_ExitThread

	arm_func_start OSi_ExitThread_ArgSpecified
OSi_ExitThread_ArgSpecified: ; 0x037FC180
	stmdb sp!, {r3, r4, r5, lr}
	ldr r2, _037FC1D8 ; =_03807680
	mov r5, r0
	ldr r2, [r2, #0x1c]
	mov r4, r1
	cmp r2, #0
	beq _037FC1C8
	ldr r1, _037FC1DC ; =OSi_ExitThread
	bl OS_InitContext
	str r4, [r5, #4]
	ldr r1, [r5]
	mov r0, r5
	orr r1, r1, #0x80
	str r1, [r5]
	mov r1, #1
	str r1, [r5, #0x48]
	bl OS_LoadContext
	b _037FC1D0
_037FC1C8:
	mov r0, r4
	bl OSi_ExitThread
_037FC1D0:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FC1D8: .word _03807680
_037FC1DC: .word OSi_ExitThread
	arm_func_end OSi_ExitThread_ArgSpecified

	arm_func_start OSi_ExitThread
OSi_ExitThread: ; 0x037FC1E0
	stmdb sp!, {r3, lr}
	ldr r1, _037FC21C ; =_03807680
	ldr r1, [r1, #8]
	ldr r3, [r1]
	ldr r2, [r3, #0x98]
	cmp r2, #0
	beq _037FC210
	mov r1, #0
	str r1, [r3, #0x98]
	mov lr, pc
	bx r2
_037FC20C:
	bl OS_DisableInterrupts
_037FC210:
	bl OSi_ExitThread_Destroy
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_037FC21C: .word _03807680
	arm_func_end OSi_ExitThread

	arm_func_start OSi_ExitThread_Destroy
OSi_ExitThread_Destroy: ; 0x037FC220
	stmdb sp!, {r4, lr}
	ldr r0, _037FC28C ; =_03807680
	ldr r0, [r0, #8]
	ldr r4, [r0]
	bl OS_DisableScheduler
	mov r0, r4
	bl OSi_UnlockAllMutex
	ldr r0, [r4, #0x5c]
	cmp r0, #0
	beq _037FC250
	mov r1, r4
	bl OSi_RemoveSpecifiedLinkFromQueue
_037FC250:
	mov r0, r4
	bl OSi_RemoveThreadFromList
	mov r1, #2
	add r0, r4, #0x80
	str r1, [r4, #0x48]
	bl OS_WakeupThread
	bl OS_EnableScheduler
	bl OS_DisableInterrupts
	mov r4, r0
	bl OSi_RescheduleThread
	mov r0, r4
	bl OS_RestoreInterrupts
	bl sub_037FDE70
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FC28C: .word _03807680
	arm_func_end OSi_ExitThread_Destroy

	arm_func_start OS_SleepThread
OS_SleepThread: ; 0x037FC290
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	bl OS_DisableInterrupts
	ldr r1, _037FC2E0 ; =_03807680
	mov r4, r0
	ldr r0, [r1, #8]
	cmp r6, #0
	ldr r5, [r0]
	beq _037FC2C4
	mov r0, r6
	mov r1, r5
	str r6, [r5, #0x5c]
	bl OSi_InsertLinkToQueue
_037FC2C4:
	mov r0, #0
	str r0, [r5, #0x48]
	bl OSi_RescheduleThread
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_037FC2E0: .word _03807680
	arm_func_end OS_SleepThread

	arm_func_start OS_WakeupThread
OS_WakeupThread: ; 0x037FC2E4
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	ldr r1, [r5]
	mov r4, r0
	cmp r1, #0
	beq _037FC35C
	mov r2, #0
	mov r3, r2
	mov r1, #1
	mov r0, r2
	b _037FC340
_037FC314:
	beq _037FC330
	ldr ip, [lr, #0x64]
	str ip, [r5]
	cmp ip, #0
	strne r3, [ip, #0x60]
	streq r2, [r5, #4]
	streq r2, [lr, #0x5c]
_037FC330:
	str r1, [lr, #0x48]
	str r0, [lr, #0x5c]
	str r0, [lr, #0x64]
	str r0, [lr, #0x60]
_037FC340:
	ldr lr, [r5]
	cmp lr, #0
	bne _037FC314
	mov r0, #0
	str r0, [r5, #4]
	str r0, [r5]
	bl OSi_RescheduleThread
_037FC35C:
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end OS_WakeupThread

	arm_func_start OS_WakeupThreadDirect
OS_WakeupThreadDirect: ; 0x037FC36C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	mov r1, #1
	mov r4, r0
	str r1, [r5, #0x48]
	bl OSi_RescheduleThread
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	arm_func_end OS_WakeupThreadDirect

	arm_func_start OS_SelectThread
OS_SelectThread: ; 0x037FC398
	ldr r0, _037FC3BC ; =_03807680
	ldr r0, [r0, #0x2c]
	b _037FC3A8
_037FC3A4:
	ldr r0, [r0, #0x4c]
_037FC3A8:
	cmp r0, #0
	ldrne r1, [r0, #0x48]
	cmpne r1, #1
	bne _037FC3A4
	bx lr
	.align 2, 0
_037FC3BC: .word _03807680
	arm_func_end OS_SelectThread

	arm_func_start OS_SetThreadPriority
OS_SetThreadPriority: ; 0x037FC3C0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r2, _037FC460 ; =_03807680
	mov r7, r0
	ldr r8, [r2, #0x2c]
	mov r6, r1
	mov r4, #0
	bl OS_DisableInterrupts
	mov r5, r0
	b _037FC3EC
_037FC3E4:
	mov r4, r8
	ldr r8, [r8, #0x4c]
_037FC3EC:
	cmp r8, #0
	cmpne r8, r7
	bne _037FC3E4
	cmp r8, #0
	ldrne r0, _037FC464 ; =_038076B4
	cmpne r8, r0
	bne _037FC418
	mov r0, r5
	bl OS_RestoreInterrupts
	mov r0, #0
	b _037FC458
_037FC418:
	ldr r0, [r8, #0x54]
	cmp r0, r6
	beq _037FC44C
	cmp r4, #0
	ldreq r1, [r7, #0x4c]
	ldreq r0, _037FC460 ; =_03807680
	streq r1, [r0, #0x2c]
	ldrne r0, [r7, #0x4c]
	strne r0, [r4, #0x4c]
	mov r0, r7
	str r6, [r7, #0x54]
	bl OSi_InsertThreadToList
	bl OSi_RescheduleThread
_037FC44C:
	mov r0, r5
	bl OS_RestoreInterrupts
	mov r0, #1
_037FC458:
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_037FC460: .word _03807680
_037FC464: .word _038076B4
	arm_func_end OS_SetThreadPriority

	arm_func_start OS_Sleep
OS_Sleep: ; 0x037FC468
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0x34
	mov r4, r0
	add r0, sp, #8
	bl OS_CreateAlarm
	ldr r0, _037FC500 ; =_03807680
	ldr r0, [r0, #8]
	ldr r0, [r0]
	str r0, [sp, #4]
	bl OS_DisableInterrupts
	ldr r1, _037FC504 ; =0x000082EA
	mov r2, #0
	umull ip, r3, r4, r1
	mla r3, r4, r2, r3
	mla r3, r2, r1, r3
	mov r5, r0
	mov r1, ip, lsr #6
	ldr r4, [sp, #4]
	add r0, sp, #8
	str r0, [r4, #0x94]
	add r2, sp, #4
	str r2, [sp]
	mov r2, r3, lsr #6
	orr r1, r1, r3, lsl #26
	ldr r3, _037FC508 ; =OSi_SleepAlarmCallback
	bl OS_SetAlarm
	mov r4, #0
	b _037FC4E0
_037FC4D8:
	mov r0, r4
	bl OS_SleepThread
_037FC4E0:
	ldr r0, [sp, #4]
	cmp r0, #0
	bne _037FC4D8
	mov r0, r5
	bl OS_RestoreInterrupts
	add sp, sp, #0x34
	ldmia sp!, {r4, r5, lr}
	bx lr
	.align 2, 0
_037FC500: .word _03807680
_037FC504: .word 0x000082EA
_037FC508: .word OSi_SleepAlarmCallback
	arm_func_end OS_Sleep

	arm_func_start OSi_SleepAlarmCallback
OSi_SleepAlarmCallback: ; 0x037FC50C
	ldr r2, [r0]
	mov r1, #0
	str r1, [r0]
	ldr ip, _037FC528 ; =OS_WakeupThreadDirect
	mov r0, r2
	str r1, [r2, #0x94]
	bx ip
	.align 2, 0
_037FC528: .word OS_WakeupThreadDirect
	arm_func_end OSi_SleepAlarmCallback

	arm_func_start OS_SetSwitchThreadCallback
OS_SetSwitchThreadCallback: ; 0x037FC52C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	ldr r1, _037FC554 ; =_03807680
	ldr r4, [r1, #0x30]
	str r5, [r1, #0x30]
	bl OS_RestoreInterrupts
	mov r0, r4
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FC554: .word _03807680
	arm_func_end OS_SetSwitchThreadCallback

	arm_func_start OS_DisableScheduler
OS_DisableScheduler: ; 0x037FC558
	stmdb sp!, {r4, lr}
	bl OS_DisableInterrupts
	ldr r2, _037FC58C ; =_03807680
	mvn r1, #0
	ldr r3, [r2, #4]
	cmp r3, r1
	addlo r1, r3, #1
	strlo r1, [r2, #4]
	movlo r4, r3
	bl OS_RestoreInterrupts
	mov r0, r4
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FC58C: .word _03807680
	arm_func_end OS_DisableScheduler

	arm_func_start OS_EnableScheduler
OS_EnableScheduler: ; 0x037FC590
	stmdb sp!, {r4, lr}
	bl OS_DisableInterrupts
	ldr r1, _037FC5C4 ; =_03807680
	mov r4, #0
	ldr r3, [r1, #4]
	cmp r3, #0
	subne r2, r3, #1
	strne r2, [r1, #4]
	movne r4, r3
	bl OS_RestoreInterrupts
	mov r0, r4
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FC5C4: .word _03807680
	arm_func_end OS_EnableScheduler
