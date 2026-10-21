	.include "asm/macros.inc"
	.include "include/overlay_00_022EF4AC.inc"

	.text

	arm_func_start Dwci_RankingSessionCancel
Dwci_RankingSessionCancel: ; 0x022EF4AC
	stmdb sp!, {r3, lr}
	ldr r0, _022EF4D4 ; =ov00_0231A2C4
	ldr r0, [r0, #0xc]
	cmp r0, #0
	blt _022EF4C4
	bl DWC_CancelGHTTPRequest
_022EF4C4:
	ldr r0, _022EF4D4 ; =ov00_0231A2C4
	mov r1, #0
	str r1, [r0, #4]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EF4D4: .word ov00_0231A2C4
	arm_func_end Dwci_RankingSessionCancel

	arm_func_start Dwci_RankingSessionShutdown
Dwci_RankingSessionShutdown: ; 0x022EF4D8
	stmdb sp!, {r3, lr}
	ldr r0, _022EF544 ; =ov00_0231A2C4
	ldr r1, [r0, #0x58]
	cmp r1, #0
	beq _022EF504
	mov r0, #7
	mov r2, #0
	bl DWC_Free
	ldr r0, _022EF544 ; =ov00_0231A2C4
	mov r1, #0
	str r1, [r0, #0x58]
_022EF504:
	ldr r0, _022EF544 ; =ov00_0231A2C4
	ldr r0, [r0, #0x64]
	cmp r0, #0
	beq _022EF528
	bl DWCi_GsFree
	ldr r0, _022EF544 ; =ov00_0231A2C4
	mov r1, #0
	str r1, [r0, #0x68]
	str r1, [r0, #0x64]
_022EF528:
	bl DWC_ShutdownGHTTP
	ldr r0, _022EF544 ; =ov00_0231A2C4
	mov r1, #2
	str r1, [r0, #4]
	mov r1, #0
	str r1, [r0, #8]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EF544: .word ov00_0231A2C4
	arm_func_end Dwci_RankingSessionShutdown

	arm_func_start Dwci_RankingSessionGetResponse
Dwci_RankingSessionGetResponse: ; 0x022EF548
	ldr r1, _022EF55C ; =ov00_0231A2C4
	ldr r2, [r1, #0x70]
	str r2, [r0]
	ldr r0, [r1, #0x6c]
	bx lr
	.align 2, 0
_022EF55C: .word ov00_0231A2C4
	arm_func_end Dwci_RankingSessionGetResponse

	arm_func_start Dwci_RankingSessionPutAsync
Dwci_RankingSessionPutAsync: ; 0x022EF560
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x34
	ldr r4, _022EF784 ; =ov00_0231A2C4
	mov sl, r0
	ldr r0, [r4, #0x10]
	mov sb, r1
	cmp r0, #1
	str r2, [sp, #0x10]
	mov r8, r3
	addne sp, sp, #0x34
	movne r0, #3
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [r4, #0x58]
	cmp r1, #0
	beq _022EF5B4
	mov r0, #7
	mov r2, #0
	bl DWC_Free
	mov r0, r4
	mov r1, #0
	str r1, [r0, #0x58]
_022EF5B4:
	add r0, r8, #0xc
	bl b64size
	mov r7, r0
	ldr r0, _022EF788 ; =ov00_0231A3EC
	bl strlen
	mov r6, r0
	ldr r0, _022EF78C ; =ov00_0231A368
	bl strlen
	mov r5, r0
	ldr r2, _022EF790 ; =ov00_0231A3F4
	add r0, sp, #0x24
	mov r1, #0x10
	mov r3, sb
	bl snprintf
	mov fp, r0
	ldr r0, _022EF794 ; =ov00_0231A3F8
	bl strlen
	str r0, [sp, #0x14]
	mov r0, sl
	bl strlen
	str r0, [sp, #0x18]
	ldr r0, _022EF784 ; =ov00_0231A2C4
	ldr r0, [r0]
	bl strlen
	mov r4, r0
	ldr r0, _022EF798 ; =ov00_0231A2D8
	bl strlen
	add r1, r4, r0
	ldr r0, [sp, #0x18]
	add r1, r0, r1
	ldr r0, [sp, #0x14]
	add r0, r0, r1
	add r0, fp, r0
	add r0, r5, r0
	add r0, r0, #0x29
	add r0, r6, r0
	add r1, r7, r0
	mov r0, #7
	bl DWC_Alloc
	ldr r1, _022EF784 ; =ov00_0231A2C4
	cmp r0, #0
	str r0, [r1, #0x58]
	addeq sp, sp, #0x34
	moveq r0, #2
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	str sl, [sp]
	ldr r3, _022EF79C ; =ov00_0231A41C
	str sb, [sp, #4]
	str r3, [sp, #8]
	ldr r2, _022EF7A0 ; =ov00_0231A448
	ldr r3, _022EF798 ; =ov00_0231A2D8
	str r2, [sp, #0xc]
	ldr r2, [r1]
	ldr r1, _022EF7A4 ; =ov00_0231A400
	bl sprintf
	ldr r0, _022EF784 ; =ov00_0231A2C4
	ldr r4, [r0, #0x58]
	mov r0, r4
	bl strlen
	add r2, r4, r0
	ldr r1, _022EF784 ; =ov00_0231A2C4
	ldr r0, _022EF788 ; =ov00_0231A3EC
	str r2, [r1, #0x60]
	bl strlen
	ldr r4, _022EF784 ; =ov00_0231A2C4
	ldr r3, [sp, #0x10]
	ldr r5, [r4, #0x60]
	add r1, sp, #0x1c
	sub r0, r5, r0
	sub r0, r0, #0x28
	str r0, [r4, #0x5c]
	str sb, [sp, #0x1c]
	str r8, [sp, #0x20]
	str r8, [sp]
	ldr r0, [r4, #0x60]
	mov r2, #8
	bl Dwci_RankingSessionEncrypt
	cmp r0, #2
	bne _022EF71C
	mov r1, r4
	ldr r1, [r1, #0x58]
	mov r0, #7
	mov r2, #0
	bl DWC_Free
	mov r0, r4
	mov r1, #0
	str r1, [r0, #0x58]
	add sp, sp, #0x34
	mov r0, #2
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022EF71C:
	ldr r0, [sp, #0x5c]
	cmp r0, #0
	beq _022EF74C
	mov r0, r4
	ldr r1, _022EF7A8 ; =ov00_0231A33C
	ldr r0, [r0, #0x5c]
	mov r2, #0x28
	bl memcpy
	mov r0, r4
	mov r1, #6
	str r1, [r0, #4]
	b _022EF76C
_022EF74C:
	ldr r0, _022EF78C ; =ov00_0231A368
	bl strlen
	mov r1, r4
	ldr r3, [r1, #0x5c]
	mov r4, #0
	mov r2, #4
	strb r4, [r3, -r0]
	str r2, [r1, #4]
_022EF76C:
	ldr r2, [sp, #0x58]
	ldr r1, _022EF784 ; =ov00_0231A2C4
	mov r0, #0
	str r2, [r1, #0x74]
	add sp, sp, #0x34
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022EF784: .word ov00_0231A2C4
_022EF788: .word ov00_0231A3EC
_022EF78C: .word ov00_0231A368
_022EF790: .word ov00_0231A3F4
_022EF794: .word ov00_0231A3F8
_022EF798: .word ov00_0231A2D8
_022EF79C: .word ov00_0231A41C
_022EF7A0: .word ov00_0231A448
_022EF7A4: .word ov00_0231A400
_022EF7A8: .word ov00_0231A33C
	arm_func_end Dwci_RankingSessionPutAsync

	arm_func_start Dwci_RankingSessionGetAsync
Dwci_RankingSessionGetAsync: ; 0x022EF7AC
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr lr, [sp, #0x10]
	mov ip, #0
	str lr, [sp]
	str ip, [sp, #4]
	bl Dwci_RankingSessionPutAsync
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_RankingSessionGetAsync

