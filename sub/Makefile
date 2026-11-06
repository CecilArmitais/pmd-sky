BUILD_DIR    := build
# Because mwldarm expects absolute paths to be WIN32 paths,
# all paths referring up from BUILD_DIR must be relative.
BACK_REL     := ..
TOOLSDIR     := ../tools
NEFNAME      := arm7
MWCCVER      := 2.0/sp2p3
PROC         := arm7tdmi
PROC_S       := arm4t
PROC_LD      := v4t
LCF_TEMPLATE := ARM7-TS.lcf.template
OPTFLAGS     := -O4,s
GLB_DEFINES  := -DSDK_ARM7

MWCCVER_NITROSDK := 2.0/sp2p3
OPTFLAGS_SDK     := -O4,s
LIB_SRC_PREFIX   := ../
PRECOMPILE_SRC_NITROSDK := ../lib/include/pch/nitro_pch.pch

LIB_C_SRCS_LIST := \
	../lib/NitroSDK/math/src/math.c \
	../lib/NitroSDK/mi/src/mi_dma.c \
	../lib/NitroSDK/mi/src/mi_memory.c \
	../lib/NitroSDK/mi/src/mi_swap.c \
	../lib/NitroSDK/os/src/os_context.c \
	../lib/NitroSDK/os/src/os_init.c \
	../lib/NitroSDK/os/src/os_irqHandler.c \
	../lib/NitroSDK/os/src/os_tick.c \
	../lib/NitroSDK/os/src/os_timer.c \
	../lib/NitroSDK/os/src/os_message.c \
	../lib/NitroSDK/os/src/os_mutex.c \
	../lib/NitroSDK/os/src/os_system.c \
	../lib/NitroSDK/pxi/src/pxi_init.c \
	../lib/NitroSDK/pxi/src/pxi_fifo.c \
	../lib/NitroSDK/wm/src/ARM7/req_AutoDeAuth.c \
	../lib/NitroSDK/wm/src/ARM7/req_AutoDisconnect.c \
	../lib/NitroSDK/wm/src/ARM7/req_SetBeaconPeriod.c \
	../lib/NitroSDK/wm/src/ARM7/req_SetBeaconTxRxInd.c \
	../lib/NitroSDK/wm/src/ARM7/req_StartTestMode.c \
	../lib/NitroSDK/wm/src/ARM7/req_StartTestRxMode.c \
	../lib/NitroSDK/wm/src/ARM7/req_StopTestMode.c \
	../lib/NitroSDK/wm/src/ARM7/req_StopTestRxMode.c \
	../lib/NitroSDK/snd/src/snd_alarm.c \
	../lib/NitroSDK/snd/src/snd_bank.c \
	../lib/NitroSDK/snd/src/snd_work.c
MWCFLAGS_C_EXTRA := -DSDK_TS -DSDK_CODE_ARM -DSDK_FINALROM -DSDK_CW -DSDK_CW_FORCE_EXPORT_SUPPORT -DNNS_FINALROM -DSDK_WIRELESS_IN_VRAM -DSDK_NOINIT -fp soft -sym on

include ../common.mk

$(PRECOMPILE_OBJ) $(PRECOMPILE_OBJ_NITROSDK) $(PRECOMPILE_OBJ_NITROSYSTEM) $(PRECOMPILE_OBJ_NITRODWC) $(PRECOMPILE_OBJ_LIBOTHER): DEFINES = $(GLB_DEFINES) -DSDK_4M

tidy:
	$(RM) -r $(BUILD_DIR)

clean: tidy

all: $(SBIN) $(ELF)

compare: COMPARE := 1
compare: all
