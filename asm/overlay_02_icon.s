	.include "asm/macros.inc"
	.include "overlay_02_icon.inc"

	.text

	arm_func_start DWCi_ICONlInit
DWCi_ICONlInit: ; 0x02335334
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _023353DC ; =MemIcon
	mov r4, r0
	ldr r0, [r1]
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, #0xc
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	ldr r1, _023353E0 ; =CN_ICON
	ldr r2, _023353DC ; =MemIcon
	ldrb r1, [r1, r4, lsl #2]
	str r0, [r2]
	strb r4, [r0, #8]
	mov r0, #0
	bl Dwci_CeinlSetExObj
	ldr lr, _023353DC ; =MemIcon
	ldr ip, _023353E4 ; =0xFE00FF00
	ldr r2, [lr]
	ldr r1, _023353E8 ; =taskRenew
	str r0, [r2]
	ldr r2, [lr]
	mov r0, #0
	ldr r5, [r2]
	mov r2, r0
	ldr r4, [r5]
	mov r3, #0x78
	and r4, r4, ip
	orr r4, r4, #0x26
	orr r4, r4, #0xe50000
	str r4, [r5]
	ldr ip, [lr]
	ldr lr, [ip]
	ldrh ip, [lr, #4]
	bic ip, ip, #0xc00
	orr ip, ip, #0x800
	strh ip, [lr, #4]
	bl Dwci_TsklForm
	ldr r1, _023353DC ; =MemIcon
	ldr r1, [r1]
	str r0, [r1, #4]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_023353DC: .word MemIcon
_023353E0: .word CN_ICON
_023353E4: .word 0xFE00FF00
_023353E8: .word taskRenew
	arm_func_end DWCi_ICONlInit

	arm_func_start DWCi_ICONlEnd
DWCi_ICONlEnd: ; 0x023353EC
	stmdb sp!, {r3, lr}
	ldr r0, _02335428 ; =MemIcon
	ldr r0, [r0]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r1, [r0, #4]
	mov r0, #0
	bl Dwci_TsklDeleteEx
	ldr r0, _02335428 ; =MemIcon
	ldr r0, [r0]
	ldr r0, [r0]
	bl DWCi_OBJlDelete
	ldr r0, _0233542C ; =MemIcon
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, pc}
	.align 2, 0
_02335428: .word MemIcon
_0233542C: .word MemIcon
	arm_func_end DWCi_ICONlEnd

	arm_func_start taskRenew
taskRenew: ; 0x02335430
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _023354C8 ; =0x04000208
	mov r4, #0
	ldrh r5, [r0]
	strh r4, [r0]
	bl WM_GetAllowedChannel
	cmp r0, #0x8000
	beq _02335458
	bl WM_GetLinkLevel
	mov r4, r0
_02335458:
	ldr r2, _023354C8 ; =0x04000208
	ldr r1, _023354CC ; =MemIcon
	ldrh r0, [r2]
	ldr r3, _023354D0 ; =CN_ICON
	mov r0, #0
	strh r5, [r2]
	ldr r2, [r1]
	ldrsb r1, [r2, #8]
	ldr r2, [r2]
	add r1, r3, r1, lsl #2
	ldrb r1, [r4, r1]
	bl Dwci_CeinlSet
	ldr r1, _023354CC ; =MemIcon
	ldr r0, _023354D4 ; =0xFE00FF00
	ldr r2, [r1]
	ldr r3, [r2]
	ldr r2, [r3]
	and r0, r2, r0
	orr r0, r0, #0x26
	orr r0, r0, #0xe50000
	str r0, [r3]
	ldr r0, [r1]
	ldr r1, [r0]
	ldrh r0, [r1, #4]
	bic r0, r0, #0xc00
	orr r0, r0, #0x800
	strh r0, [r1, #4]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_023354C8: .word 0x04000208
_023354CC: .word MemIcon
_023354D0: .word CN_ICON
_023354D4: .word 0xFE00FF00
	arm_func_end taskRenew
