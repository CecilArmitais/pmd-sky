	.include "asm/macros.inc"
	.include "overlay_02_anime.inc"

	.text

	arm_func_start DWCi_ANIMElInitEx
DWCi_ANIMElInitEx: ; 0x023343DC
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r0
	mov r0, #0xc
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	ldr r2, _0233449C ; =MemAni
	mov r1, #0x47
	str r0, [r2]
	strb r4, [r0, #8]
	mov r0, #0
	bl Dwci_CeinlSetExObj
	ldr lr, _0233449C ; =MemAni
	ldr r1, _023344A0 ; =PLT_ANIME
	ldr r2, [lr]
	ldrb r4, [r1, r4]
	str r0, [r2, #4]
	ldr r0, [lr]
	ldr ip, _023344A4 ; =0xFE00FF00
	ldr r5, [r0, #4]
	ldr r1, _023344A8 ; =taskAnime
	ldrh r3, [r5, #4]
	mov r0, #1
	mov r2, #0
	bic r3, r3, #0xc00
	orr r3, r3, #0x400
	strh r3, [r5, #4]
	ldr r5, [lr]
	mov r3, #0x78
	ldr r6, [r5, #4]
	ldr r5, [r6]
	bic r5, r5, #0xc00
	str r5, [r6]
	ldrh r5, [r6, #4]
	bic r5, r5, #0xf000
	orr r4, r5, r4, lsl #12
	strh r4, [r6, #4]
	ldr r4, [lr]
	ldr r4, [r4, #4]
	ldr lr, [r4]
	and ip, lr, ip
	orr ip, ip, #0x8b
	orr ip, ip, #0xe60000
	str ip, [r4]
	bl Dwci_TsklForm
	ldr r1, _0233449C ; =MemAni
	ldr r1, [r1]
	str r0, [r1]
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0233449C: .word MemAni
_023344A0: .word PLT_ANIME
_023344A4: .word 0xFE00FF00
_023344A8: .word taskAnime
	arm_func_end DWCi_ANIMElInitEx

	arm_func_start DWCi_ANIMElEnd
DWCi_ANIMElEnd: ; 0x023344AC
	stmdb sp!, {r3, lr}
	ldr r1, _023344E0 ; =MemAni
	mov r0, #1
	ldr r1, [r1]
	ldr r1, [r1]
	bl Dwci_TsklDeleteEx
	ldr r0, _023344E0 ; =MemAni
	ldr r0, [r0]
	ldr r0, [r0, #4]
	bl DWCi_OBJlDelete
	ldr r0, _023344E4 ; =MemAni
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, pc}
	.align 2, 0
_023344E0: .word MemAni
_023344E4: .word MemAni
	arm_func_end DWCi_ANIMElEnd

	arm_func_start taskAnime
taskAnime: ; 0x023344E8
	stmdb sp!, {r3, lr}
	ldr r0, _023345A8 ; =MemAni
	mov r1, #0x28
	ldr r0, [r0]
	ldrb r0, [r0, #9]
	add r0, r0, #1
	bl FX_ModS32
	ldr r2, _023345A8 ; =MemAni
	mov r1, #5
	ldr r3, [r2]
	strb r0, [r3, #9]
	ldr r0, [r2]
	ldrb r0, [r0, #9]
	bl FX_DivS32
	ldr r2, _023345A8 ; =MemAni
	add r1, r0, #0x47
	ldr r2, [r2]
	mov r0, #0
	ldr r2, [r2, #4]
	bl Dwci_CeinlSet
	ldr r1, _023345A8 ; =MemAni
	ldr ip, _023345AC ; =PLT_ANIME
	ldr r2, [r1]
	ldr r0, _023345B0 ; =0xFE00FF00
	ldr r3, [r2, #4]
	ldrh r2, [r3, #4]
	bic r2, r2, #0xc00
	orr r2, r2, #0x400
	strh r2, [r3, #4]
	ldr r2, [r1]
	ldrb lr, [r2, #8]
	ldr r3, [r2, #4]
	ldr r2, [r3]
	ldrb ip, [ip, lr]
	bic r2, r2, #0xc00
	str r2, [r3]
	ldrh r2, [r3, #4]
	bic r2, r2, #0xf000
	orr r2, r2, ip, lsl #12
	strh r2, [r3, #4]
	ldr r1, [r1]
	ldr r2, [r1, #4]
	ldr r1, [r2]
	and r0, r1, r0
	orr r0, r0, #0x8b
	orr r0, r0, #0xe60000
	str r0, [r2]
	ldmia sp!, {r3, pc}
	.align 2, 0
_023345A8: .word MemAni
_023345AC: .word PLT_ANIME
_023345B0: .word 0xFE00FF00
	arm_func_end taskAnime
