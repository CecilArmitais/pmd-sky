	.include "asm/macros.inc"
	.include "asm/include/wl_ApList.inc"

	.text

	arm_func_start UpdateApList
UpdateApList: ; 0x027F4B7C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r3, _027F4CBC ; =0x0380FFF4
	mov sb, r2
	ldr r2, [r3]
	mov fp, r0
	add r0, sb, #1
	mov sl, r1
	add r4, r2, #0x23c
	bl WL_ReadByte
	cmp r0, #0x20
	bhi _027F4CB4
	mov r6, #4
	mov r7, r6
	mov r8, #0x400
	mov r5, #0
	b _027F4BFC
_027F4BBC:
	ldrh r0, [r4]
	cmp r0, #0
	beq _027F4BF0
	add r0, r4, #6
	add r1, sl, #0x24
	bl MatchMacAdrs
	cmp r0, #0
	bne _027F4C1C
	ldrh r0, [r4, #0x30]
	cmp r0, r8
	movlo r8, r0
	movlo r7, r5
	b _027F4BF4
_027F4BF0:
	mov r6, r5
_027F4BF4:
	add r5, r5, #1
	add r4, r4, #0x32
_027F4BFC:
	cmp r5, #4
	blo _027F4BBC
	cmp r6, #4
	movne r5, r6
	bne _027F4C1C
	cmp r7, #4
	movne r5, r7
	beq _027F4CB4
_027F4C1C:
	ldr r0, _027F4CBC ; =0x0380FFF4
	mov r2, #0x32
	mul r4, r5, r2
	ldr r0, [r0]
	add r5, r0, #0x23c
	add r6, r5, r4
	mov r1, r6
	mov r0, #0
	bl MIi_CpuClear16
	mov r0, #0x400
	strh r0, [r6, #0x30]
	ldrh r1, [sl, #0x12]
	add r0, r6, #6
	and r1, r1, #0xff
	strh r1, [r5, r4]
	strh fp, [r6, #2]
	add r1, sl, #0x24
	bl sub_027EA0E0
	add r0, sb, #1
	bl WL_ReadByte
	strh r0, [r6, #0xc]
	mov r7, #0
	add r5, sb, #2
	add r4, r6, #0xe
	b _027F4C98
_027F4C80:
	add r0, r5, r7
	bl WL_ReadByte
	mov r1, r0
	add r0, r4, r7
	bl WL_WriteByte
	add r7, r7, #1
_027F4C98:
	ldrh r0, [r6, #0xc]
	cmp r7, r0
	blo _027F4C80
	ldrh r0, [sl, #0x34]
	strh r0, [r6, #0x2e]
	ldrh r0, [sl, #0x36]
	strh r0, [r6, #4]
_027F4CB4:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027F4CBC: .word 0x0380FFF4
	arm_func_end UpdateApList

	arm_func_start InitApList
InitApList: ; 0x027F4CC0
	ldr r1, _027F4CDC ; =0x0380FFF4
	ldr ip, _027F4CE0 ; =MIi_CpuClear16
	ldr r1, [r1]
	mov r0, #0
	mov r2, #0xc8
	add r1, r1, #0x23c
	bx ip
	.align 2, 0
_027F4CDC: .word 0x0380FFF4
_027F4CE0: .word MIi_CpuClear16
	arm_func_end InitApList

	arm_func_start UpdateApListTask
UpdateApListTask: ; 0x027F4CE4
	ldr r0, _027F4D28 ; =0x0380FFF4
	mov r3, #0
	ldr r0, [r0]
	add r2, r0, #0x23c
	mov r0, r3
_027F4CF8:
	ldrh r1, [r2, #0x30]
	cmp r1, #0
	beq _027F4D18
	sub r1, r1, #1
	strh r1, [r2, #0x30]
	ldrh r1, [r2, #0x30]
	cmp r1, #0
	streqh r0, [r2]
_027F4D18:
	add r3, r3, #1
	cmp r3, #4
	blo _027F4CF8
	bx lr
	.align 2, 0
_027F4D28: .word 0x0380FFF4
	arm_func_end UpdateApListTask
