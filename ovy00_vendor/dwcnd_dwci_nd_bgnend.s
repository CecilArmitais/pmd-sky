	.include "asm/macros.inc"
	.include "include/dwcnd_dwci_nd_bgnend.inc"

	.text

	arm_local_func_start strAlloc
strAlloc: ; 0x022EFC3C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	bl DWCi_Ndi_strlen
	ldr r1, _022EFC84 ; =cleanupCallback
	mov r4, r0
	ldr r2, [r1, #0xc]
	add r0, r4, #1
	mov r1, #4
	blx r2
	movs r5, r0
	beq _022EFC7C
	mov r1, r6
	mov r2, r4
	bl DWCi_Ndi_memcpy
	mov r0, #0
	strb r0, [r5, r4]
_022EFC7C:
	mov r0, r5
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022EFC84: .word cleanupCallback
	arm_func_end strAlloc

	arm_func_start DWCi_NdStartup
DWCi_NdStartup: ; 0x022EFC88
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr ip, _022EFE18 ; =cleanupCallback
	mov r5, r0
	mov r4, r1
	str r5, [ip, #0xc]
	mov r1, #0
	ldr r0, [sp, #0x20]
	str r4, [ip, #0x20]
	str r0, [ip, #0x18]
	str r1, [ip, #0x1c]
	str r1, [ip, #0x28]
	str r1, [ip, #0x2c]
	str r1, [ip, #0x30]
	str r1, [ip, #4]
	sub r0, r1, #1
	str r0, [ip, #0x24]
	str r1, [ip, #8]
	ldr r0, _022EFE1C ; =DWCi_Ndi_macaddr
	mov r7, r2
	mov r6, r3
	str r1, [ip, #0x10]
	bl DWCi_Ndi_getMacAddress
	ldr r0, _022EFE20 ; =DWCi_Ndi_userAgent
	bl DWCi_Ndi_getUserAgent
	mov r0, r7
	bl strAlloc
	ldr r1, _022EFE18 ; =cleanupCallback
	cmp r0, #0
	str r0, [r1, #0x10]
	beq _022EFDD4
	mov r0, r6
	bl strAlloc
	ldr r1, _022EFE18 ; =cleanupCallback
	cmp r0, #0
	str r0, [r1, #8]
	beq _022EFDD4
	ldr r1, [sp, #0x18]
	ldr r0, _022EFE24 ; =DWCi_Ndi_dwcgamecd
	mov r2, #4
	bl DWCi_Ndi_encodeBASE64
	ldr r1, _022EFE24 ; =DWCi_Ndi_dwcgamecd
	mov r2, #0
	strb r2, [r1, r0]
	ldr r1, [sp, #0x1c]
	ldr r0, _022EFE28 ; =DWCi_Ndi_password
	mov r2, #0x10
	bl DWCi_Ndi_encodeBASE64
	ldr r1, _022EFE28 ; =DWCi_Ndi_password
	mov r2, #0
	strb r2, [r1, r0]
	bl DWCi_Ndi_initHttpCallback
	cmp r0, #0
	beq _022EFDA0
	bl DWCi_Ndi_initLockGlobal
	cmp r0, #0
	beq _022EFDA0
	mov r0, r5
	mov r1, r4
	mov r2, #0xa
	bl NHTTP_Startup
	cmp r0, #0
	beq _022EFD9C
	ldr r0, _022EFE2C ; =DWCi_Ndi_strApinfo
	bl DWCi_Ndi_getApInfo
	ldr r1, _022EFE18 ; =cleanupCallback
	str r0, [r1, #4]
	mov r0, #1
	str r0, [r1, #0x14]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022EFD9C:
	bl DWCi_Ndi_exitLockGlobal
_022EFDA0:
	ldr r1, _022EFE18 ; =cleanupCallback
	ldr r0, [r1, #8]
	ldr r1, [r1, #0x20]
	blx r1
	ldr r1, _022EFE18 ; =cleanupCallback
	ldr r0, [r1, #0x10]
	ldr r1, [r1, #0x20]
	blx r1
	ldr r0, _022EFE18 ; =cleanupCallback
	mov r1, #8
	str r1, [r0, #0x1c]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022EFDD4:
	ldr r1, _022EFE18 ; =cleanupCallback
	ldr r0, [r1, #8]
	cmp r0, #0
	beq _022EFDEC
	ldr r1, [r1, #0x20]
	blx r1
_022EFDEC:
	ldr r1, _022EFE18 ; =cleanupCallback
	ldr r0, [r1, #0x10]
	cmp r0, #0
	beq _022EFE04
	ldr r1, [r1, #0x20]
	blx r1
_022EFE04:
	ldr r0, _022EFE18 ; =cleanupCallback
	mov r1, #1
	str r1, [r0, #0x1c]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022EFE18: .word cleanupCallback
_022EFE1C: .word DWCi_Ndi_macaddr
_022EFE20: .word DWCi_Ndi_userAgent
_022EFE24: .word DWCi_Ndi_dwcgamecd
_022EFE28: .word DWCi_Ndi_password
_022EFE2C: .word DWCi_Ndi_strApinfo
	arm_func_end DWCi_NdStartup

	arm_local_func_start nhttpCleanupCallback
nhttpCleanupCallback: ; 0x022EFE30
	stmdb sp!, {r3, lr}
	bl DWCi_Ndi_freeAttr
	bl DWCi_Ndi_exitLockGlobal
	bl DWCi_Ndi_exitHttpCallback
	ldr r1, _022EFE70 ; =cleanupCallback
	ldr r0, [r1, #8]
	ldr r1, [r1, #0x20]
	blx r1
	ldr r1, _022EFE70 ; =cleanupCallback
	ldr r0, [r1, #0x10]
	ldr r1, [r1, #0x20]
	blx r1
	ldr r0, _022EFE70 ; =cleanupCallback
	ldr r0, [r0]
	blx r0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EFE70: .word cleanupCallback
	arm_func_end nhttpCleanupCallback

	arm_func_start DWCi_NdCleanupAsync
DWCi_NdCleanupAsync: ; 0x022EFE74
	ldr r1, _022EFE90 ; =cleanupCallback
	mov r2, #0
	str r2, [r1, #0x14]
	str r0, [r1]
	ldr ip, _022EFE94 ; =NHTTP_CleanupAsync
	ldr r0, _022EFE98 ; =nhttpCleanupCallback
	bx ip
	.align 2, 0
_022EFE90: .word cleanupCallback
_022EFE94: .word NHTTP_CleanupAsync
_022EFE98: .word nhttpCleanupCallback
	arm_func_end DWCi_NdCleanupAsync

	.bss

cleanupCallback:
	.space 0x4
	.global DWCi_Ndi_isExistApinfo
DWCi_Ndi_isExistApinfo:
	.space 0x4
	.global DWCi_Ndi_authtoken
DWCi_Ndi_authtoken:
	.space 0x4
	.global DWCi_Ndi_alloc
DWCi_Ndi_alloc:
	.space 0x4
	.global DWCi_Ndi_serverURL
DWCi_Ndi_serverURL:
	.space 0x4
	.global DWCi_Ndi_isOpened
DWCi_Ndi_isOpened:
	.space 0x4
	.global DWCi_Ndi_dlcallback
DWCi_Ndi_dlcallback:
	.space 0x4
	.global DWCi_Ndi_error
DWCi_Ndi_error:
	.space 0x4
	.global DWCi_Ndi_free
DWCi_Ndi_free:
	.space 0x4
	.global DWCi_Ndi_nhttpid
DWCi_Ndi_nhttpid:
	.space 0x4
	.global DWCi_Ndi_dlattr
DWCi_Ndi_dlattr:
	.space 0xC
	.global DWCi_Ndi_dwcgamecd
DWCi_Ndi_dwcgamecd:
	.space 0xC
	.global DWCi_Ndi_macaddr
DWCi_Ndi_macaddr:
	.space 0x14
	.global DWCi_Ndi_strApinfo
DWCi_Ndi_strApinfo:
	.space 0x18
	.global DWCi_Ndi_password
DWCi_Ndi_password:
	.space 0x1C
	.global DWCi_Ndi_userAgent
DWCi_Ndi_userAgent:
	.space 0x24
