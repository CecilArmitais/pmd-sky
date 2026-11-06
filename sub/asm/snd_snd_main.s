	.include "asm/macros.inc"
	.include "asm/include/snd_snd_main.inc"

	.text

	arm_func_start SND_Init
SND_Init: ; 0x037FEEF8
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r1, _037FEF54 ; =_03807934
	mov r4, r0
	ldr r0, [r1]
	cmp r0, #0
	bne _037FEF48
	mov r0, #1
	str r0, [r1]
	bl SND_CommandInit
	mov r0, #0x400
	str r0, [sp]
	ldr r0, _037FEF58 ; =_038079A4
	ldr r1, _037FEF5C ; =SndThread
	ldr r3, _037FEF60 ; =_03807E48
	mov r2, #0
	str r4, [sp, #4]
	bl OS_CreateThread
	ldr r0, _037FEF58 ; =_038079A4
	bl OS_WakeupThreadDirect
_037FEF48:
	add sp, sp, #8
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_037FEF54: .word _03807934
_037FEF58: .word _038079A4
_037FEF5C: .word SndThread
_037FEF60: .word _03807E48
	arm_func_end SND_Init

	arm_func_start SND_StartIntervalTimer
SND_StartIntervalTimer: ; 0x037FEF64
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	bl OS_GetTick
	ldr r3, _037FEFA8 ; =sub_037FEFEC
	adds ip, r0, #0x10000
	str r3, [sp, #4]
	mov lr, #0
	str lr, [sp, #8]
	adc r2, r1, #0
	ldr r3, _037FEFAC ; =0x00000AA8
	ldr r0, _037FEFB0 ; =_03807978
	mov r1, ip
	str lr, [sp]
	bl OS_SetPeriodicAlarm
	add sp, sp, #0xc
	ldmia sp!, {lr}
	bx lr
	.align 2, 0
_037FEFA8: .word sub_037FEFEC
_037FEFAC: .word 0x00000AA8
_037FEFB0: .word _03807978
	arm_func_end SND_StartIntervalTimer

	arm_func_start sub_037FEFB4
sub_037FEFB4: ; 0x037FEFB4
	ldr ip, _037FEFC0 ; =OS_CancelAlarm
	ldr r0, _037FEFC4 ; =_03807978
	bx ip
	.align 2, 0
_037FEFC0: .word OS_CancelAlarm
_037FEFC4: .word _03807978
	arm_func_end sub_037FEFB4

	arm_func_start sub_037FEFC8
sub_037FEFC8: ; 0x037FEFC8
	ldr ip, _037FEFDC ; =OS_SendMessage
	ldr r0, _037FEFE0 ; =_03807958
	mov r1, #2
	mov r2, #0
	bx ip
	.align 2, 0
_037FEFDC: .word OS_SendMessage
_037FEFE0: .word _03807958
	arm_func_end sub_037FEFC8

	arm_func_start SNDi_LockMutex
SNDi_LockMutex: ; 0x037FEFE4
	bx lr
	arm_func_end SNDi_LockMutex

	arm_func_start SNDi_UnlockMutex
SNDi_UnlockMutex: ; 0x037FEFE8
	bx lr
	arm_func_end SNDi_UnlockMutex

	arm_func_start sub_037FEFEC
sub_037FEFEC: ; 0x037FEFEC
	ldr ip, _037FF000 ; =OS_SendMessage
	ldr r0, _037FF004 ; =_03807958
	mov r1, #1
	mov r2, #0
	bx ip
	.align 2, 0
_037FF000: .word OS_SendMessage
_037FF004: .word _03807958
	arm_func_end sub_037FEFEC

	arm_func_start SndThread
SndThread: ; 0x037FF008
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x10
	ldr r0, _037FF0E8 ; =_03807958
	ldr r1, _037FF0EC ; =_03807938
	mov r2, #8
	bl OS_InitMessageQueue
	ldr r0, _037FF0F0 ; =_03807978
	bl OS_CreateAlarm
	bl SND_ExChannelInit
	bl SND_SeqInit
	bl SND_AlarmInit
	bl sub_037FE69C
	mov r0, #0
	mov r1, r0
	mov r2, r0
	mov r3, r0
	bl SND_SetOutputSelector
	mov r0, #0x7f
	bl sub_037FE7BC
	bl OS_GetTick
	ldr r2, _037FF0F4 ; =sub_037FEFEC
	adds r4, r0, #0x10000
	str r2, [sp, #4]
	mov r0, #0
	str r0, [sp, #8]
	str r0, [sp]
	adc r2, r1, #0
	ldr r3, _037FF0F8 ; =0x00000AA8
	ldr r0, _037FF0F0 ; =_03807978
	mov r1, r4
	bl OS_SetPeriodicAlarm
	ldr r7, _037FF0E8 ; =_03807958
	mov r4, #1
	add r6, sp, #0xc
	mov r8, #0
	mov r5, r4
_037FF098:
	mov r0, r7
	mov r1, r6
	mov r2, r5
	mov sb, r8
	bl OS_ReceiveMessage
	ldr r0, [sp, #0xc]
	cmp r0, #1
	beq _037FF0C0
	cmp r0, #2
	b _037FF0C4
_037FF0C0:
	mov sb, r4
_037FF0C4:
	bl SND_UpdateExChannel
	bl SND_CommandProc
	mov r0, sb
	bl SND_SeqMain
	mov r0, sb
	bl SND_ExChannelMain
	bl SND_UpdateSharedWork
	bl SND_CalcRandom
	b _037FF098
	.align 2, 0
_037FF0E8: .word _03807958
_037FF0EC: .word _03807938
_037FF0F0: .word _03807978
_037FF0F4: .word sub_037FEFEC
_037FF0F8: .word 0x00000AA8
	arm_func_end SndThread
