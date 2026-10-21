	.include "asm/macros.inc"
	.include "include/aplist.inc"

	.text

	arm_func_start WCM_ClearApList
WCM_ClearApList: ; 0x022D6BDC
	stmdb sp!, {r4, lr}
	bl OS_DisableInterrupts
	mov r4, r0
	bl WCMi_GetSystemWork
	cmp r0, #0
	bne _022D6C00
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, pc}
_022D6C00:
	add r1, r0, #0x2000
	ldr r0, [r1, #0x270]
	cmp r0, #0
	beq _022D6C24
	ldr r2, [r1, #0x274]
	cmp r2, #0
	ble _022D6C24
	mov r1, #0
	bl MI_CpuFill8
_022D6C24:
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, pc}
	arm_func_end WCM_ClearApList

	arm_func_start WCM_CountApList
WCM_CountApList: ; 0x022D6C30
	stmdb sp!, {r3, r4, r5, lr}
	bl OS_DisableInterrupts
	mov r4, r0
	bl WCMi_GetSystemWork
	cmp r0, #0
	mov r5, #0
	bne _022D6C5C
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
_022D6C5C:
	add r0, r0, #0x2000
	ldr r1, [r0, #0x270]
	cmp r1, #0
	beq _022D6C78
	ldr r0, [r0, #0x274]
	cmp r0, #0xc
	ldrhi r5, [r1]
_022D6C78:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end WCM_CountApList

	arm_func_start WCM_LockApList
WCM_LockApList: ; 0x022D6C88
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	mov r4, r0
	bl WCMi_GetSystemWork
	cmp r0, #0
	bne _022D6CB4
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022D6CB4:
	add r1, r0, #0x2000
	cmp r5, #0
	ldrb r1, [r1, #0x26a]
	beq _022D6CDC
	cmp r1, #0
	movne r5, #1
	moveq r5, #0
	add r0, r0, #0x2000
	mov r1, #1
	b _022D6CF0
_022D6CDC:
	cmp r1, #0
	movne r5, #1
	moveq r5, #0
	add r0, r0, #0x2000
	mov r1, #0
_022D6CF0:
	strb r1, [r0, #0x26a]
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end WCM_LockApList

	arm_func_start WCM_PointApList
WCM_PointApList: ; 0x022D6D04
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	bl OS_DisableInterrupts
	mov r5, r0
	bl WCMi_GetSystemWork
	cmp r0, #0
	bne _022D6D30
	mov r0, r5
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022D6D30:
	mov r0, r4
	bl WcmSearchIndexedApList
	movs r4, r0
	mov r0, r5
	bne _022D6D50
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022D6D50:
	bl OS_RestoreInterrupts
	add r0, r4, #0x10
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end WCM_PointApList

	arm_func_start WCMi_EntryApList
WCMi_EntryApList: ; 0x022D6D5C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, r0
	mov r4, r1
	bl WCMi_GetSystemWork
	movs r6, r0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	add r0, r6, #0x2000
	ldrb r0, [r0, #0x26a]
	cmp r0, #0
	ldreqh r0, [r5, #0x3c]
	cmpeq r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	add r0, r5, #4
	bl WcmSearchApList
	movs r7, r0
	bne _022D6DA4
	bl WcmAllocApList
	mov r7, r0
_022D6DA4:
	cmp r7, #0
	addeq r0, r6, #0x2000
	ldreq r0, [r0, #0x278]
	cmpeq r0, #1
	bne _022D6DC0
	bl WcmGetOldestApList
	mov r7, r0
_022D6DC0:
	cmp r7, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, r5
	add r1, r7, #0x10
	mov r2, #0xc0
	strh r4, [r7, #2]
	bl MIi_CpuCopyFast
	mov r0, r7
	bl WcmAppendApList
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end WCMi_EntryApList

	arm_func_start WcmAllocApList
WcmAllocApList: ; 0x022D6DE8
	stmdb sp!, {r4, lr}
	bl WCMi_GetSystemWork
	add r2, r0, #0x2000
	ldr r1, [r2, #0x270]
	mov r0, #0
	cmp r1, #0
	ldmeqia sp!, {r4, pc}
	ldr r3, [r2, #0x274]
	cmp r3, #0xc
	ldmlsia sp!, {r4, pc}
	ldr r2, _022D6EB0 ; =0x4EC4EC4F
	sub r3, r3, #0xc
	umull r2, ip, r3, r2
	movs ip, ip, lsr #6
	ldmeqia sp!, {r4, pc}
	ldr r2, [r1]
	cmp ip, r2
	ldmlsia sp!, {r4, pc}
	mov lr, r0
	cmp ip, #0
	bls _022D6E64
	add r4, r1, #0xc
	mov r2, #0xd0
_022D6E44:
	mul r0, lr, r2
	ldrb r3, [r4, r0]
	add r0, r4, r0
	cmp r3, #0
	beq _022D6E64
	add lr, lr, #1
	cmp lr, ip
	blo _022D6E44
_022D6E64:
	cmp lr, ip
	ldmhsia sp!, {r4, pc}
	mov r2, #1
	strb r2, [r0]
	ldr r3, [r1]
	mov r2, #0
	str r3, [r0, #4]
	str r2, [r0, #0xc]
	ldr r2, [r1, #8]
	str r2, [r0, #8]
	str r0, [r1, #8]
	ldr r2, [r0, #8]
	cmp r2, #0
	strne r0, [r2, #0xc]
	streq r0, [r1, #4]
	ldr r2, [r1]
	add r2, r2, #1
	str r2, [r1]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D6EB0: .word 0x4EC4EC4F
	arm_func_end WcmAllocApList

	arm_func_start WcmGetOldestApList
WcmGetOldestApList: ; 0x022D6EB4
	stmdb sp!, {r3, lr}
	bl WCMi_GetSystemWork
	add r0, r0, #0x2000
	ldr r1, [r0, #0x270]
	cmp r1, #0
	beq _022D6EDC
	ldr r0, [r0, #0x274]
	cmp r0, #0xc
	ldrhi r0, [r1, #4]
	ldmhiia sp!, {r3, pc}
_022D6EDC:
	mov r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end WcmGetOldestApList

	arm_func_start WcmSearchApList
WcmSearchApList: ; 0x022D6EE4
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl WCMi_GetSystemWork
	add r0, r0, #0x2000
	mov r4, #0
	cmp r5, #0
	ldr r1, [r0, #0x270]
	moveq r0, r4
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r1, #0
	beq _022D6F48
	ldr r0, [r0, #0x274]
	cmp r0, #0xc
	bls _022D6F48
	ldr r4, [r1, #4]
	cmp r4, #0
	beq _022D6F48
_022D6F28:
	mov r1, r5
	add r0, r4, #0x14
	bl WCM_CompareBssID
	cmp r0, #0
	bne _022D6F48
	ldr r4, [r4, #0xc]
	cmp r4, #0
	bne _022D6F28
_022D6F48:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end WcmSearchApList

	arm_func_start WcmSearchIndexedApList
WcmSearchIndexedApList: ; 0x022D6F50
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl WCMi_GetSystemWork
	add r1, r0, #0x2000
	ldr r2, [r1, #0x270]
	mov r0, #0
	cmp r2, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r1, #0x274]
	cmp r1, #0xc
	ldmlsia sp!, {r4, pc}
	ldr r0, [r2, #4]
	cmp r0, #0
	ldmeqia sp!, {r4, pc}
_022D6F88:
	ldr r1, [r0, #4]
	cmp r1, r4
	ldrne r0, [r0, #0xc]
	cmpne r0, #0
	bne _022D6F88
	ldmia sp!, {r4, pc}
	arm_func_end WcmSearchIndexedApList

	arm_func_start WcmAppendApList
WcmAppendApList: ; 0x022D6FA0
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl WCMi_GetSystemWork
	add r1, r0, #0x2000
	ldr r0, [r1, #0x270]
	cmp r4, #0
	cmpne r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r1, #0x274]
	cmp r1, #0xc
	ldmlsia sp!, {r4, pc}
	ldr r3, [r0, #4]
	cmp r3, #0
	beq _022D7018
_022D6FD8:
	cmp r3, r4
	bne _022D700C
	ldr r2, [r3, #8]
	ldr r1, [r3, #0xc]
	cmp r2, #0
	strne r1, [r2, #0xc]
	streq r1, [r0, #4]
	ldr r2, [r3, #0xc]
	ldr r1, [r3, #8]
	cmp r2, #0
	strne r1, [r2, #8]
	streq r1, [r0, #8]
	b _022D7018
_022D700C:
	ldr r3, [r3, #0xc]
	cmp r3, #0
	bne _022D6FD8
_022D7018:
	mov r1, #0
	str r1, [r4, #0xc]
	ldr r1, [r0, #8]
	str r1, [r4, #8]
	str r4, [r0, #8]
	ldr r1, [r4, #8]
	cmp r1, #0
	strne r4, [r1, #0xc]
	streq r4, [r0, #4]
	cmp r3, #0
	ldmneia sp!, {r4, pc}
	ldr r1, [r0]
	str r1, [r4, #4]
	ldr r1, [r0]
	add r1, r1, #1
	str r1, [r0]
	ldmia sp!, {r4, pc}
	arm_func_end WcmAppendApList

