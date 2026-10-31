	.include "asm/macros.inc"
	.include "asm/include/wm_req_AutoDisconnect.inc"

	.text

	arm_func_start WMSP_AutoDisconnect
WMSP_AutoDisconnect: ; 0x027E87B8
	ldr ip, _027E87C8 ; =WMSP_DisconnectCore
	mov r1, #1
	mov r2, #0
	bx ip
	.align 2, 0
_027E87C8: .word WMSP_DisconnectCore
	arm_func_end WMSP_AutoDisconnect
