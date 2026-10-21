	.include "asm/macros.inc"
	.include "include/mb_fileinfo.inc"

	.text

	arm_func_start MB_GetSegmentLength
MB_GetSegmentLength: ; 0x022C4698
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x60
	mov r4, #0
	movs r7, r0
	mov r5, r4
	beq _022C46E4
	ldr ip, [r7, #0x2c]
	ldr r3, [r7, #0x24]
	add r1, sp, #0
	mov r2, #0x60
	sub r6, ip, r3
	bl FS_ReadFile
	cmp r0, #0x60
	mov r0, r7
	mov r1, r6
	mov r2, #0
	addhs r4, sp, #0
	bl FS_SeekFile
	b _022C46E8
_022C46E4:
	ldr r4, _022C4714 ; =0x027FFE00
_022C46E8:
	cmp r4, #0
	beq _022C4708
	ldr r1, [r4, #0x2c]
	ldr r0, [r4, #0x3c]
	add r1, r1, #0x268
	add r5, r1, r0
	cmp r5, #0x10000
	movlo r5, #0x10000
_022C4708:
	mov r0, r5
	add sp, sp, #0x60
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C4714: .word 0x027FFE00
	arm_func_end MB_GetSegmentLength

	arm_func_start MB_ReadSegment
MB_ReadSegment: ; 0x022C4718
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x6c
	str r2, [sp, #4]
	cmp r2, #0x164
	mov r2, #0
	mov sl, r0
	mov sb, r1
	str r2, [sp, #0x10]
	blo _022C4B70
	ldr r4, [sp, #4]
	mov r5, sb
	str r2, [sp, #0xc]
	mov r6, r2
	mov fp, r2
	cmp sl, #0
	add r5, r5, #0x160
	sub r4, r4, #0x160
	beq _022C4790
	ldr r7, [sl, #0x2c]
	ldr r3, [sl, #0x24]
	mov r2, #0x160
	sub r3, r7, r3
	str r3, [sp, #8]
	bl FS_ReadFile
	cmp r0, #0x160
	ldr r7, [sb, #0x80]
	movlt r4, fp
	cmp r7, #0
	moveq r7, #0x1000000
	b _022C480C
_022C4790:
	ldr r0, _022C4B7C ; =0x027FFE00
	mov r1, #1
	ldr r7, [r0, #0x80]
	add r0, sp, #0x24
	cmp r7, #0
	moveq r7, #0x1000000
	str r1, [sp, #0xc]
	bl FS_InitFile
	ldr r0, _022C4B80 ; =ov00_0231881C
	mov r1, #3
	bl FS_FindArchive
	mov r1, r0
	mvn r0, #0
	str r0, [sp]
	add r0, sp, #0x24
	mov r2, #0
	add r3, r7, #0x88
	bl FS_OpenFileDirect
	ldr r2, [sp, #0x50]
	ldr r1, [sp, #0x48]
	ldr r0, _022C4B7C ; =0x027FFE00
	sub r1, r2, r1
	str r1, [sp, #8]
	mov r1, sb
	mov r2, #0x160
	add sl, sp, #0x24
	bl MI_CpuCopy8
	ldr r0, [sb, #0x60]
	orr r0, r0, #0x6000
	orr r0, r0, #0x400000
	str r0, [sb, #0x60]
_022C480C:
	cmp r4, #0x88
	movlo r4, #0
	blo _022C4844
	ldr r1, [sp, #8]
	mov r0, sl
	add r1, r1, r7
	mov r2, #0
	bl FS_SeekFile
	mov r0, sl
	mov r1, r5
	mov r2, #0x88
	bl FS_ReadFile
	add r5, r5, #0x88
	sub r4, r4, #0x88
_022C4844:
	cmp r4, #0x70
	blo _022C48BC
	mov r0, r5
	mov r6, r5
	bl MBi_InitCache
	mov r0, #3
	str r0, [sp]
	mov r0, r6
	mov r1, #0
	mov r2, #0x160
	mov r3, sb
	add r5, r5, #0x70
	sub r4, r4, #0x70
	bl MBi_AttachCacheBuffer
	ldr r8, [sl, #8]
	mov r7, #0
	b _022C488C
_022C4888:
	add r7, r7, #1
_022C488C:
	cmp r7, #3
	bge _022C48A0
	ldrsb r0, [r8, r7]
	cmp r0, #0
	bne _022C4888
_022C48A0:
	mov r0, r8
	mov r2, r7
	add r1, r6, #0x10
	bl MI_CpuCopy8
	str r7, [r6, #0x14]
	str r8, [r6, #0x18]
	b _022C48C0
_022C48BC:
	mov r4, #0
_022C48C0:
	cmp r4, #0x10
	movlo r4, #0
	blo _022C4910
	mov r0, #0
	str r0, [r5]
	ldr r1, [sl, #0x24]
	ldr r0, [sp, #8]
	ldr r2, [sb, #0x20]
	add r0, r0, r1
	add r0, r2, r0
	str r0, [r5, #4]
	ldr r1, [sl, #0x24]
	ldr r0, [sp, #8]
	ldr r2, [sb, #0x30]
	add r0, r0, r1
	add r0, r2, r0
	mov fp, r5
	str r0, [r5, #8]
	add r5, r5, #0x10
	sub r4, r4, #0x10
_022C4910:
	ldr r1, [sb, #0x2c]
	ldr r0, [sb, #0x3c]
	add r0, r1, r0
	cmp r4, r0
	blo _022C49B8
	ldr r7, [sl, #0x24]
	ldr r1, [fp, #4]
	mov r0, sl
	sub r1, r1, r7
	mov r2, #0
	bl FS_SeekFile
	ldr r2, [sb, #0x2c]
	mov r0, sl
	mov r1, r5
	bl FS_ReadFile
	mov r0, #3
	str r0, [sp]
	ldr r1, [fp, #4]
	ldr r2, [sb, #0x2c]
	mov r0, r6
	mov r3, r5
	bl MBi_AttachCacheBuffer
	ldr r1, [fp, #8]
	ldr r4, [sb, #0x2c]
	mov r0, sl
	mov r2, #0
	sub r1, r1, r7
	bl FS_SeekFile
	ldr r2, [sb, #0x3c]
	mov r0, sl
	add r1, r5, r4
	bl FS_ReadFile
	mov r0, #3
	str r0, [sp]
	ldr r1, [fp, #8]
	ldr r2, [sb, #0x3c]
	add r3, r5, r4
	mov r0, r6
	bl MBi_AttachCacheBuffer
	mov r0, #1
	str r0, [sp, #0x10]
	b _022C4A8C
_022C49B8:
	cmp r4, #0xcc00
	blo _022C4A8C
	ldr r7, [sl, #0x24]
	ldr r4, [fp, #4]
	mov r0, sl
	sub r1, r4, r7
	mov r2, #0
	bl FS_SeekFile
	mov r0, sl
	mov r1, r5
	mov r2, #0x4400
	bl FS_ReadFile
	mov r0, #3
	str r0, [sp]
	mov r0, r6
	mov r1, r4
	mov r2, #0x4400
	mov r3, r5
	bl MBi_AttachCacheBuffer
	add r1, r4, #0x4400
	mov r0, sl
	sub r1, r1, r7
	mov r2, #0
	bl FS_SeekFile
	mov r0, sl
	add r1, r5, #0x4400
	mov r2, #0x4400
	bl FS_ReadFile
	mov r0, #2
	str r0, [sp]
	mov r0, r6
	add r1, r4, #0x4400
	mov r2, #0x4400
	add r3, r5, #0x4400
	bl MBi_AttachCacheBuffer
	add r1, r4, #0x8800
	mov r0, sl
	sub r1, r1, r7
	mov r2, #0
	bl FS_SeekFile
	mov r0, sl
	add r1, r5, #0x8800
	mov r2, #0x4400
	bl FS_ReadFile
	mov r0, #2
	str r0, [sp]
	add r1, r4, #0x8800
	add r3, r5, #0x8800
	mov r0, r6
	mov r2, #0x4400
	bl MBi_AttachCacheBuffer
	mov r0, #1
	str r0, [sp, #0x10]
_022C4A8C:
	ldr r1, [sp, #8]
	mov r0, sl
	mov r2, #0
	bl FS_SeekFile
	ldr r0, [sp, #0xc]
	cmp r0, #0
	beq _022C4B58
	add r0, sp, #0x24
	bl FS_CloseFile
	ldr r0, [sp, #0x10]
	cmp r0, #0
	beq _022C4B58
	ldr r1, [sb, #0x20]
	ldr r0, _022C4B84 ; =ov00_02318818
	str r1, [sp, #0x14]
	ldr r2, [sb, #0x28]
	ldr r1, [sb, #0x20]
	ldr r4, [r0]
	sub r0, r2, r1
	str r0, [sp, #0x18]
	ldr r2, [r6, #0x48]
	ldr r1, [sb, #0x20]
	add r0, sp, #0x14
	sub r1, r2, r1
	str r1, [sp, #0x1c]
	ldr r1, [sp, #4]
	mov r2, #0x8000
	str r1, [sp, #0x20]
	mov r1, #0x4000
	mov r3, #1
	bl MBi_ReadSegmentHeader
	ldr r0, [r4, #4]
	cmp r0, #0
	beq _022C4B40
	add r7, sp, #0x14
	mov r5, #0
_022C4B1C:
	ldmia r4, {r1, r2}
	mov r0, r7
	mov r3, r5
	add r2, r1, r2
	bl MBi_ReadSegmentHeader
	add r4, r4, #8
	ldr r0, [r4, #4]
	cmp r0, #0
	bne _022C4B1C
_022C4B40:
	ldr r1, [sb, #0x28]
	ldr r2, _022C4B88 ; =_02000AAC
	ldr r3, [r6, #0x48]
	ldr r0, _022C4B8C ; =0xE12FFF1E
	sub r1, r2, r1
	str r0, [r3, r1]
_022C4B58:
	ldr r0, [sp, #0x10]
	cmp r0, #0
	beq _022C4B70
	ldr r1, [sp, #4]
	mov r0, sb
	bl DC_FlushRange
_022C4B70:
	ldr r0, [sp, #0x10]
	add sp, sp, #0x6c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022C4B7C: .word 0x027FFE00
_022C4B80: .word ov00_0231881C
_022C4B84: .word ov00_02318818
_022C4B88: .word _start_AutoloadDoneCallback
_022C4B8C: .word 0xE12FFF1E
	arm_func_end MB_ReadSegment

	arm_func_start MBi_ReadSegmentHeader
MBi_ReadSegmentHeader: ; 0x022C4B90
	stmdb sp!, {r3, lr}
	mov lr, r1
	ldr ip, [r0]
	ldr r1, [r0, #0xc]
	cmp lr, #0x4000
	movlo lr, #0x4000
	cmp r2, #0x8000
	movhi r2, #0x8000
	cmp lr, ip
	add r1, ip, r1
	movlo lr, ip
	cmp r2, r1
	movhi r2, r1
	cmp lr, r2
	ldmhsia sp!, {r3, pc}
	cmp r3, #0
	beq _022C4BEC
	ldr r0, [r0, #8]
	sub r2, r2, lr
	add r0, r0, lr
	mov r1, #0
	bl MI_CpuFill8
	ldmia sp!, {r3, pc}
_022C4BEC:
	ldr r3, [r0, #4]
	ldr r1, [r0, #8]
	add r0, r3, lr
	add r1, r1, lr
	sub r2, r2, lr
	bl MI_CpuCopy8
	ldmia sp!, {r3, pc}
	arm_func_end MBi_ReadSegmentHeader

	arm_func_start MB_RegisterFile
MB_RegisterFile: ; 0x022C4C08
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r8, r0
	mov r7, r1
	mov r4, #0xff
	bl OS_DisableInterrupts
	mov r5, r0
	bl MBi_IsStarted
	cmp r0, #0
	bne _022C4C3C
	mov r0, r5
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022C4C3C:
	ldr r0, _022C4E8C ; =ov00_0232502C
	ldr r0, [r0]
	add r1, r0, #0x1000
	ldrb r1, [r1, #0x524]
	add r1, r1, #1
	cmp r1, #0x10
	ble _022C4C68
	mov r0, r5
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022C4C68:
	ldr r1, _022C4E90 ; =0x000005D4
	mov r6, #0
_022C4C70:
	mla r2, r6, r1, r0
	add r2, r2, #0x1000
	ldr r3, [r2, #0xd40]
	cmp r3, r8
	bne _022C4C94
	mov r0, r5
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022C4C94:
	ldrb r2, [r2, #0xd52]
	cmp r2, #0
	moveq r4, r6
	beq _022C4CB4
	add r2, r6, #1
	and r6, r2, #0xff
	cmp r6, #0x10
	blo _022C4C70
_022C4CB4:
	cmp r6, #0x10
	bne _022C4CCC
	mov r0, r5
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022C4CCC:
	ldr r1, _022C4E90 ; =0x000005D4
	ldr r2, _022C4E8C ; =ov00_0232502C
	mul r6, r4, r1
	add r0, r0, r6
	add r0, r0, #0x1000
	str r8, [r0, #0xd40]
	ldr r0, [r2]
	mov r1, r7
	add r0, r0, #0x388
	add r0, r0, #0x1400
	add sb, r0, r6
	mov r0, sb
	bl MBi_MakeDownloadFileInfo
	add r0, r8, #0x1c
	add r1, sb, #0xc4
	mov r2, #0x20
	bl MI_CpuCopy8
	ldr r0, _022C4E8C ; =ov00_0232502C
	mov r1, sb
	ldr r0, [r0]
	add r0, r0, #0x12c
	add r0, r0, #0x1c00
	add r0, r0, r6
	bl MBi_MakeBlockInfoTable
	cmp r0, #0
	bne _022C4D44
	mov r0, r5
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022C4D44:
	ldr r0, _022C4E8C ; =ov00_0232502C
	mov r1, r8
	ldr r2, [r0]
	add r0, r2, #0x6c
	add r0, r0, #0x1800
	add r0, r0, r6
	add r2, r2, #0x1300
	bl MBi_MakeGameInfo
	ldr r1, _022C4E8C ; =ov00_0232502C
	ldr r0, [r1]
	add r0, r0, r6
	add r0, r0, #0x1000
	strb r4, [r0, #0xd21]
	ldr r0, [r1]
	add r0, r0, #0x6c
	add r0, r0, #0x1800
	add r0, r0, r6
	bl MB_AddGameInfo
	ldr r2, _022C4E8C ; =ov00_0232502C
	ldr r3, _022C4E94 ; =ov00_0231F568
	ldr r1, [r2]
	ldrb r0, [r3]
	add r1, r1, r6
	add r1, r1, #0x1000
	strb r0, [r1, #0xd1f]
	ldr r1, [r2]
	mov r4, #1
	add r1, r1, r6
	add r1, r1, #0x1d00
	strh r4, [r1, #0x4e]
	ldr r1, [r2]
	add r8, r7, #0x1e8
	add r1, r1, r6
	add r1, r1, #0x1000
	str r7, [r1, #0xd44]
	ldr r1, [r2]
	add r4, r7, #0x258
	add r1, r1, r6
	add r1, r1, #0x1000
	str r8, [r1, #0xd54]
	ldr r1, [r2]
	add r7, r0, #1
	add r0, r1, r6
	add r0, r0, #0x1000
	str r4, [r0, #0xd58]
	ldr r0, [r2]
	strb r7, [r3]
	add r0, r0, r6
	add r0, r0, #0x1000
	ldr r0, [r0, #0xd54]
	ldr r0, [r0, #0x6c]
	cmp r0, #0
	beq _022C4E50
	bl MBi_IsTaskAvailable
	cmp r0, #0
	bne _022C4E50
	ldr r0, _022C4E8C ; =ov00_0232502C
	ldr r0, [r0]
	add r0, r0, #0xce0
	add r0, r0, #0x7000
	bl MBi_InitTaskInfo
	ldr r0, _022C4E8C ; =ov00_0232502C
	mov r1, #0x800
	ldr r0, [r0]
	add r0, r0, #0x4e0
	add r0, r0, #0x7000
	bl MBi_InitTaskThread
_022C4E50:
	ldr r2, _022C4E8C ; =ov00_0232502C
	mov r3, #1
	ldr r1, [r2]
	mov r0, r5
	add r1, r1, r6
	add r1, r1, #0x1000
	strb r3, [r1, #0xd52]
	ldr r1, [r2]
	add r1, r1, #0x1000
	ldrb r2, [r1, #0x524]
	add r2, r2, #1
	strb r2, [r1, #0x524]
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022C4E8C: .word ov00_0232502C
_022C4E90: .word 0x000005D4
_022C4E94: .word ov00_0231F568
	arm_func_end MB_RegisterFile

	arm_func_start MBi_MakeDownloadFileInfo
MBi_MakeDownloadFileInfo: ; 0x022C4E98
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r2, #0x22c0000
	mov r4, r1
	mov r5, r0
	str r2, [sp]
	ldr r0, [r4, #0x24]
	ldr r7, _022C4F08 ; =ov00_0231812C
	str r0, [r5]
	ldr r0, [r4, #0x34]
	add r8, r5, #0xc
	str r0, [r5, #4]
	mov sb, #0
	add r6, sp, #0
_022C4ECC:
	mov r0, r4
	mov r1, r7
	mov r2, r8
	mov r3, r6
	bl MBi_SetSegmentInfo
	add sb, sb, #1
	cmp sb, #3
	add r8, r8, #0x10
	add r7, r7, #4
	blt _022C4ECC
	add r0, r4, #0x160
	add r1, r5, #0x3c
	mov r2, #0x88
	bl MI_CpuCopy8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022C4F08: .word ov00_0231812C
	arm_func_end MBi_MakeDownloadFileInfo

	arm_func_start MBi_SetSegmentInfo
MBi_SetSegmentInfo: ; 0x022C4F0C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, [r1]
	mov r7, r0
	mov r6, r2
	mov r5, r3
	cmp r1, #0
	beq _022C4F3C
	cmp r1, #1
	beq _022C4F88
	cmp r1, #2
	beq _022C5058
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022C4F3C:
	ldr r0, [r7, #0x28]
	cmp r0, #0x2000000
	blo _022C4F80
	cmp r0, #0x22c0000
	bhs _022C4F80
	ldr r1, [r7, #0x2c]
	add r0, r0, r1
	cmp r0, #0x22c0000
	bhi _022C4F80
	str r1, [r6, #8]
	ldr r0, [r7, #0x28]
	str r0, [r6, #4]
	str r0, [r6]
	ldr r0, [r6, #0xc]
	bic r0, r0, #1
	str r0, [r6, #0xc]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022C4F80:
	bl OS_Terminate
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022C4F88:
	ldr ip, [r7, #0x38]
	ldr r1, [r7, #0x3c]
	mov r2, #0
	mov r4, r2
	cmp ip, #0x2000000
	add r3, ip, r1
	blo _022C4FD4
	ldr r0, _022C5078 ; =0x023FE800
	cmp ip, r0
	bhs _022C4FD4
	cmp r3, #0x2300000
	bls _022C5000
	cmp r3, r0
	bhs _022C4FCC
	cmp r1, #0x40000
	movls r4, #1
	bls _022C5000
_022C4FCC:
	mov r2, #1
	b _022C5000
_022C4FD4:
	ldr r1, _022C507C ; =0x037F8000
	cmp ip, r1
	blo _022C4FFC
	add r0, r1, #0x17000
	cmp ip, r0
	bhs _022C4FFC
	cmp r3, r0
	movls r4, #1
	movhi r2, #1
	b _022C5000
_022C4FFC:
	mov r2, #1
_022C5000:
	cmp r2, #1
	bne _022C500C
	bl OS_Terminate
_022C500C:
	ldr r0, [r7, #0x3c]
	cmp r4, #0
	str r0, [r6, #8]
	ldr r0, [r7, #0x38]
	str r0, [r6, #4]
	ldreq r0, [r6, #4]
	streq r0, [r6]
	beq _022C5044
	ldr r0, [r5]
	str r0, [r6]
	ldr r1, [r5]
	ldr r0, [r6, #8]
	add r0, r1, r0
	str r0, [r5]
_022C5044:
	ldr r0, [r6, #0xc]
	bic r0, r0, #1
	orr r0, r0, #1
	str r0, [r6, #0xc]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022C5058:
	ldr r0, _022C5080 ; =0x027FFE00
	mov r1, #0x160
	stmib r6, {r0, r1}
	str r0, [r6]
	ldr r0, [r6, #0xc]
	bic r0, r0, #1
	str r0, [r6, #0xc]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C5078: .word 0x023FE800
_022C507C: .word 0x037F8000
_022C5080: .word 0x027FFE00
	arm_func_end MBi_SetSegmentInfo

	arm_func_start MBi_MakeBlockInfoTable
MBi_MakeBlockInfoTable: ; 0x022C5084
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov sl, r0
	add r6, sl, #0xc
	cmp r1, #0
	mov r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	mov r2, r0
_022C50A0:
	str r0, [sl, r2, lsl #2]
	add r3, r1, r2, lsl #4
	add r2, r2, #1
	ldr r3, [r3, #0x14]
	and r2, r2, #0xff
	cmp r2, #3
	add r0, r0, r3
	blo _022C50A0
	mov sb, #0
	ldr r4, _022C514C ; =ov00_0232502C
	strh sb, [r6]
	add r5, r1, #0xc
_022C50D0:
	ldr r0, [r4]
	add r7, r5, sb, lsl #4
	add r0, r0, #0x1000
	ldr r1, [r0, #0x318]
	ldr r8, [r7, #8]
	add r0, r8, r1
	sub r0, r0, #1
	bl _u32_div_f
	mov r1, sb, lsl #1
	ldrh r3, [r6, r1]
	mov r2, r0, lsl #0x10
	ldr r1, [r7, #4]
	add r2, r3, r2, lsr #16
	mov r3, r2, lsl #0x10
	mov r0, sb
	mov r2, r8
	mov r7, r3, lsr #0x10
	bl IsAbleToLoad
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	cmp sb, #2
	addlo r0, r6, sb, lsl #1
	strloh r7, [r0, #2]
	add r0, sb, #1
	and sb, r0, #0xff
	strhsh r7, [sl, #0x12]
	cmp sb, #3
	blo _022C50D0
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022C514C: .word ov00_0232502C
	arm_func_end MBi_MakeBlockInfoTable

	arm_func_start MBi_get_blockinfo
MBi_get_blockinfo: ; 0x022C5150
	stmdb sp!, {r3, r4, r5, lr}
	ldrh r4, [r1, #0x12]
	cmp r2, r4
	movhs r0, #0
	ldmhsia sp!, {r3, r4, r5, pc}
	mov ip, #2
_022C5168:
	add r4, r1, ip, lsl #1
	ldrh r4, [r4, #0xc]
	cmp r2, r4
	bhs _022C5188
	sub r4, ip, #1
	mov ip, r4, lsl #0x18
	movs ip, ip, asr #0x18
	bpl _022C5168
_022C5188:
	cmp ip, #0
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, pc}
	ldr r4, _022C5200 ; =ov00_0232502C
	add r5, r1, ip, lsl #1
	ldr lr, [r4]
	ldrh r5, [r5, #0xc]
	add lr, lr, #0x1000
	ldr lr, [lr, #0x318]
	sub r5, r2, r5
	mul r2, r5, lr
	add r3, r3, #0xc
	add r5, r3, ip, lsl #4
	ldr r3, [r5, #8]
	sub lr, r3, r2
	str lr, [r0, #4]
	ldr r3, [r4]
	add r3, r3, #0x1000
	ldr r3, [r3, #0x318]
	cmp lr, r3
	strhi r3, [r0, #4]
	ldr r1, [r1, ip, lsl #2]
	add r1, r2, r1
	str r1, [r0, #8]
	ldr r1, [r5]
	add r1, r2, r1
	str r1, [r0]
	strb ip, [r0, #0xc]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022C5200: .word ov00_0232502C
	arm_func_end MBi_get_blockinfo

	arm_func_start MBi_IsAbleToRecv
MBi_IsAbleToRecv: ; 0x022C5204
	ldr r3, _022C52A8 ; =ov00_0231812C
	ldr r0, [r3, r0, lsl #2]
	cmp r0, #0
	beq _022C5248
	cmp r0, #1
	beq _022C5264
	cmp r0, #2
	bne _022C5298
	ldr r0, _022C52AC ; =0x027FFE00
	cmp r1, r0
	blo _022C52A0
	add r1, r1, r2
	add r0, r0, #0x160
	cmp r1, r0
	bhi _022C52A0
	mov r0, #1
	bx lr
_022C5248:
	cmp r1, #0x2000000
	blo _022C52A0
	add r0, r1, r2
	cmp r0, #0x22c0000
	bhi _022C52A0
	mov r0, #1
	bx lr
_022C5264:
	cmp r1, #0x22c0000
	blo _022C527C
	add r0, r1, r2
	cmp r0, #0x2300000
	movls r0, #1
	bxls lr
_022C527C:
	cmp r1, #0x2000000
	blo _022C52A0
	add r0, r1, r2
	cmp r0, #0x2300000
	bhi _022C52A0
	mov r0, #1
	bx lr
_022C5298:
	mov r0, #0
	bx lr
_022C52A0:
	mov r0, #0
	bx lr
	.align 2, 0
_022C52A8: .word ov00_0231812C
_022C52AC: .word 0x027FFE00
	arm_func_end MBi_IsAbleToRecv

	arm_func_start IsAbleToLoad
IsAbleToLoad: ; 0x022C52B0
	stmdb sp!, {r3, lr}
	ldr r3, _022C5370 ; =ov00_0231812C
	ldr r3, [r3, r0, lsl #2]
	cmp r3, #0
	beq _022C52D4
	cmp r3, #1
	beq _022C52DC
	cmp r3, #2
	bne _022C5360
_022C52D4:
	bl MBi_IsAbleToRecv
	ldmia sp!, {r3, pc}
_022C52DC:
	cmp r1, #0x2000000
	blo _022C5334
	ldr r0, _022C5374 ; =0x023FE800
	cmp r1, r0
	bhs _022C5334
	cmp r1, #0x2300000
	add r1, r1, r2
	bhs _022C5308
	cmp r1, #0x2300000
	movhi r0, #0
	ldmhiia sp!, {r3, pc}
_022C5308:
	cmp r1, #0x2300000
	movls r0, #1
	ldmlsia sp!, {r3, pc}
	ldr r0, _022C5374 ; =0x023FE800
	cmp r1, r0
	bhs _022C532C
	cmp r2, #0x40000
	movls r0, #1
	ldmlsia sp!, {r3, pc}
_022C532C:
	mov r0, #0
	ldmia sp!, {r3, pc}
_022C5334:
	ldr r3, _022C5378 ; =0x037F8000
	cmp r1, r3
	blo _022C5368
	add r0, r3, #0x17000
	cmp r1, r0
	bhs _022C5368
	add r1, r1, r2
	cmp r1, r0
	movls r0, #1
	movhi r0, #0
	ldmia sp!, {r3, pc}
_022C5360:
	mov r0, #0
	ldmia sp!, {r3, pc}
_022C5368:
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022C5370: .word ov00_0231812C
_022C5374: .word 0x023FE800
_022C5378: .word 0x037F8000
	arm_func_end IsAbleToLoad

