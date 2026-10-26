	.include "asm/macros.inc"
	.include "include/gsXML.inc"

	.text

	arm_func_start gsXmlWriterGetData
gsXmlWriterGetData: ; 0x022F8CD0
	ldr r0, [r0]
	bx lr
	arm_func_end gsXmlWriterGetData

	arm_func_start gsXmlWriterGetDataLength
gsXmlWriterGetDataLength: ; 0x022F8CD8
	ldr r0, [r0, #4]
	bx lr
	arm_func_end gsXmlWriterGetDataLength
