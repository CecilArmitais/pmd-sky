	.include "asm/macros.inc"
	.include "overlay_02_search.inc"

	.text

	arm_func_start Dwci_SearchlInit
Dwci_SearchlInit: ; 0x02347028
	stmdb sp!, {r3, lr}
	ldr r0, _02347054 ; =ov02_0235AB44
	ldr r0, [r0]
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02347058 ; =0x00001E60
	mov r1, #0x20
	bl DWCi_HEAPlAllocEx
	ldr r1, _02347054 ; =ov02_0235AB44
	str r0, [r1]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02347054: .word ov02_0235AB44
_02347058: .word 0x00001E60
	arm_func_end Dwci_SearchlInit

	arm_func_start Dwci_SearchlEnd
Dwci_SearchlEnd: ; 0x0234705C
	stmdb sp!, {r3, lr}
	ldr r0, _02347088 ; =ov02_0235AB44
	ldr r0, [r0]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
_02347070:
	bl WM_GetAllowedChannel
	cmp r0, #0x8000
	bne _02347070
	ldr r0, _0234708C ; =ov02_0235AB44
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, pc}
	.align 2, 0
_02347088: .word ov02_0235AB44
_0234708C: .word ov02_0235AB44
	arm_func_end Dwci_SearchlEnd

	arm_func_start Dwci_SearchlBegin
Dwci_SearchlBegin: ; 0x02347090
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _02347150 ; =ov02_0235AB44
	mov r0, #0
	ldr r1, [r1]
	mov r2, #0x348
	add r1, r1, #0x1300
	bl MIi_CpuClear16
	ldr r0, _02347150 ; =ov02_0235AB44
	ldr r1, _02347154 ; =Search_Callback
	ldr r0, [r0]
	mov r2, #3
	bl WM_Initialize
	cmp r0, #2
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r4, _02347150 ; =ov02_0235AB44
_023470D0:
	ldr r0, [r4]
	add r0, r0, #0x28c
	add r0, r0, #0x1400
	bl WM_ReadStatus
	ldr ip, [r4]
	add r0, ip, #0x1600
	ldrh r0, [r0, #0x8c]
	cmp r0, #2
	bne _023470D0
	add r0, ip, #0x248
	ldr r5, _02347158 ; =ov02_02352D80
	add lr, r0, #0x1400
	mov r4, #4
_02347104:
	ldmia r5!, {r0, r1, r2, r3}
	stmia lr!, {r0, r1, r2, r3}
	subs r4, r4, #1
	bne _02347104
	ldr r0, [r5]
	add r1, ip, #0xf00
	str r0, [lr]
	add r0, ip, #0x1000
	str r1, [r0, #0x648]
	bl WM_GetDispersionScanPeriod
	ldr r1, _02347150 ; =ov02_0235AB44
	ldr r1, [r1]
	add r1, r1, #0x1600
	strh r0, [r1, #0x50]
	bl Search_StartScan
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02347150: .word ov02_0235AB44
_02347154: .word Search_Callback
_02347158: .word ov02_02352D80
	arm_func_end Dwci_SearchlBegin

	arm_func_start Search_StartScan
Search_StartScan: ; 0x0234715C
	stmdb sp!, {r3, lr}
	ldr r1, _02347188 ; =ov02_0235AB44
	ldr r0, _0234718C ; =Search_Callback
	ldr r1, [r1]
	add r1, r1, #0x248
	add r1, r1, #0x1400
	bl WM_StartScanEx
	cmp r0, #2
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_02347188: .word ov02_0235AB44
_0234718C: .word Search_Callback
	arm_func_end Search_StartScan

	arm_func_start Dwci_SearchlStop
Dwci_SearchlStop: ; 0x02347190
	stmdb sp!, {r4, lr}
	ldr r1, _02347224 ; =ov02_0235AB44
	mov r2, #1
	ldr r0, [r1]
	add r0, r0, #0x1000
	strb r2, [r0, #0xe5c]
	ldr r0, [r1]
	add r0, r0, #0x28c
	add r0, r0, #0x1400
	bl WM_ReadStatus
	ldr r0, _02347224 ; =ov02_0235AB44
	ldr r0, [r0]
	add r0, r0, #0x1600
	ldrh r0, [r0, #0x8c]
	cmp r0, #2
	beq _0234720C
	ldr r0, _02347228 ; =Search_Callback
	bl WM_Reset
	cmp r0, #2
	movne r0, #0
	ldmneia sp!, {r4, pc}
	ldr r4, _02347224 ; =ov02_0235AB44
_023471E8:
	ldr r0, [r4]
	add r0, r0, #0x28c
	add r0, r0, #0x1400
	bl WM_ReadStatus
	ldr r0, [r4]
	add r0, r0, #0x1600
	ldrh r0, [r0, #0x8c]
	cmp r0, #2
	bne _023471E8
_0234720C:
	ldr r0, _02347228 ; =Search_Callback
	bl WM_End
	cmp r0, #2
	movne r0, #0
	moveq r0, #1
	ldmia sp!, {r4, pc}
	.align 2, 0
_02347224: .word ov02_0235AB44
_02347228: .word Search_Callback
	arm_func_end Dwci_SearchlStop

	arm_func_start Dwci_SearchlGetApInfo
Dwci_SearchlGetApInfo: ; 0x0234722C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r1, _02347280 ; =ov02_0235AB44
	mov r6, #0
	ldr r1, [r1]
	ldr r5, _02347284 ; =ov02_02352D78
	add r8, r1, #0x1300
	mov r7, r6
	str r8, [r0]
	mov r4, #6
_02347250:
	mov r1, r5
	mov r2, r4
	add r0, r8, #0x20
	bl memcmp
	cmp r0, #0
	add r7, r7, #1
	addne r6, r6, #1
	cmp r7, #0x14
	add r8, r8, #0x2a
	blt _02347250
	mov r0, r6
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02347280: .word ov02_0235AB44
_02347284: .word ov02_02352D78
	arm_func_end Dwci_SearchlGetApInfo

	arm_func_start Search_Callback
Search_Callback: ; 0x02347288
	stmdb sp!, {r3, lr}
	ldrh r1, [r0, #2]
	cmp r1, #0
	ldmneia sp!, {r3, pc}
	ldr r1, _023472E8 ; =ov02_0235AB44
	ldr r1, [r1]
	add r1, r1, #0x1000
	ldrb r1, [r1, #0xe5c]
	cmp r1, #0
	ldreqh r1, [r0]
	cmpeq r1, #0x26
	ldmneia sp!, {r3, pc}
	ldrh r1, [r0, #8]
	cmp r1, #4
	beq _023472D8
	cmp r1, #5
	bne _023472E0
	bl Search_RenewInfo
	bl Search_StartScan
	ldmia sp!, {r3, pc}
_023472D8:
	bl Search_StartScan
	ldmia sp!, {r3, pc}
_023472E0:
	bl OS_Terminate
	ldmia sp!, {r3, pc}
	.align 2, 0
_023472E8: .word ov02_0235AB44
	arm_func_end Search_Callback

	arm_func_start Search_RenewInfo
Search_RenewInfo: ; 0x023472EC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x88
	ldr r1, _023474B4 ; =ov02_0235AB44
	mov fp, r0
	ldr r2, [r1]
	mov r1, #0x400
	add r0, r2, #0xf00
	add r2, r2, #0x1300
	str r2, [sp]
	bl DC_InvalidateRange
	ldrh r0, [fp, #0xe]
	mov sl, #0
	cmp r0, #0
	addle sp, sp, #0x88
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02347328:
	add r0, fp, sl, lsl #2
	ldr r4, [r0, #0x10]
	ldrb r0, [r4, #0xc]
	cmp r0, #0
	beq _0234749C
	ldrh r0, [r4, #0x3c]
	cmp r0, #0
	bne _0234749C
	ldr r7, [sp]
	mov r5, #0
	mov r6, #6
_02347354:
	mov r2, r6
	add r0, r4, #4
	add r1, r7, #0x20
	bl memcmp
	cmp r0, #0
	beq _0234737C
	add r5, r5, #1
	cmp r5, #0x14
	add r7, r7, #0x2a
	blt _02347354
_0234737C:
	cmp r5, #0x14
	bne _023473C8
	ldr r8, [sp]
	ldr r7, _023474B8 ; =ov02_02352D78
	mov r5, #0
	mov r6, #6
_02347394:
	mov r1, r7
	mov r2, r6
	add r0, r8, #0x20
	bl memcmp
	cmp r0, #0
	beq _023473BC
	add r5, r5, #1
	cmp r5, #0x14
	add r8, r8, #0x2a
	blt _02347394
_023473BC:
	cmp r5, #0x14
	addeq sp, sp, #0x88
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023473C8:
	ldr r0, [sp]
	mov r1, #0x2a
	mla sb, r5, r1, r0
	add r0, r4, #4
	add r1, sb, #0x20
	mov r2, #6
	bl MI_CpuCopy8
	mov r1, sb
	add r0, r4, #0xc
	mov r2, #0x20
	bl MI_CpuCopy8
	add r0, fp, sl, lsl #1
	ldrh r0, [r0, #0x50]
	strh r0, [sb, #0x26]
	ldrh r0, [r4, #0x2c]
	tst r0, #0x10
	moveq r0, #0
	streqb r0, [sb, #0x28]
	beq _0234749C
	mov r2, #1
	add r0, sp, #4
	mov r1, r4
	strb r2, [sb, #0x28]
	bl WM_GetOtherElements
	ldrb r8, [sp, #4]
	mov r7, #0
	cmp r8, #0
	ble _0234749C
	ldr r5, _023474BC ; =ov02_02352D74
	mov r4, #4
	add r6, sp, #4
_02347444:
	add r1, r6, r7, lsl #3
	ldrb r0, [r1, #4]
	cmp r0, #0x30
	moveq r0, #2
	streqb r0, [sb, #0x28]
	beq _0234749C
	cmp r0, #0xdd
	bne _02347490
	ldrb r0, [r1, #5]
	cmp r0, #4
	blo _02347490
	ldr r0, [r1, #8]
	mov r1, r5
	mov r2, r4
	bl memcmp
	cmp r0, #0
	moveq r0, #2
	streqb r0, [sb, #0x28]
	beq _0234749C
_02347490:
	add r7, r7, #1
	cmp r7, r8
	blt _02347444
_0234749C:
	ldrh r0, [fp, #0xe]
	add sl, sl, #1
	cmp sl, r0
	blt _02347328
	add sp, sp, #0x88
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_023474B4: .word ov02_0235AB44
_023474B8: .word ov02_02352D78
_023474BC: .word ov02_02352D74
	arm_func_end Search_RenewInfo
