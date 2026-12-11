BUILD_DIR    := build
# Because mwldarm expects absolute paths to be WIN32 paths,
# all paths referring up from BUILD_DIR must be relative.
BACK_REL     := ..
LIBS          = -L$(BACK_REL)/$(WORK_DIR)/lib/NitroSDK/components/ichneumon
TOOLSDIR     := ../tools
NEFNAME      := arm7
MWCCVER      := 2.0/sp2p3
PROC         := arm7tdmi
PROC_S       := arm4t
PROC_LD      := v4t
LCF_TEMPLATE := ARM7-TS.lcf.template
OPTFLAGS     := -O4,s
GLB_DEFINES  := -DSDK_ARM7 -DSDK_TS -DSDK_CODE_ARM -DSDK_FINALROM -DSDK_NOINIT

MWCCVER_NITROSDK := 2.0/sp1p2
OPTFLAGS_SDK     := -O4,s
LIB_SRC_PREFIX   := ../
PRECOMPILE_SRC_NITROSDK := ../lib/include/pch/nitro_pch.pch
EXTRA_LIB_OBJS := $(BUILD_DIR)/lib/NitroSDK/ctrdg/src/ARM7/ctrdg_1.o $(BUILD_DIR)/lib/NitroSDK/rtc/src/ARM7/gpio_1.o

LIB_C_SRCS_LIST := \
	../lib/NitroSDK/math/src/math.c \
	../lib/NitroSDK/mi/src/mi_dma.c \
	../lib/NitroSDK/mi/src/mi_memory.c \
	../lib/NitroSDK/mi/src/mi_swap.c \
	../lib/NitroSDK/os/src/os_context.c \
	../lib/NitroSDK/os/src/os_init.c \
	../lib/NitroSDK/os/src/os_reset.c \
	../lib/NitroSDK/os/src/os_irqHandler.c \
	../lib/NitroSDK/os/src/os_tick.c \
	../lib/NitroSDK/os/src/os_timer.c \
	../lib/NitroSDK/os/src/os_message.c \
	../lib/NitroSDK/os/src/os_mutex.c \
	../lib/NitroSDK/spi/src/ARM7/spi.c \
	../lib/NitroSDK/spi/src/ARM7/nvram/nvram.c \
	../lib/NitroSDK/spi/src/ARM7/nvram/nvram_instruction.c \
	../lib/NitroSDK/spi/src/ARM7/tp/tp.c \
	../lib/NitroSDK/spi/src/ARM7/tp/tp_sampling.c \
	../lib/NitroSDK/spi/src/ARM7/pm/pm_send.c \
	../lib/NitroSDK/spi/src/ARM7/pm/pm.c \
	../lib/NitroSDK/spi/src/ARM7/pm/pm_sleep.c \
	../lib/NitroSDK/spi/src/ARM7/pm/pm_utility.c \
	../lib/NitroSDK/spi/src/ARM7/pm/pm_selfBlink.c \
	../lib/NitroSDK/spi/src/ARM7/pm/pm_pmic.c \
	../lib/NitroSDK/os/src/os_irqTable.c \
	../lib/NitroSDK/os/src/os_spinLock.c \
	../lib/NitroSDK/os/src/os_system.c \
	../lib/NitroSDK/os/src/os_interrupt.c \
	../lib/NitroSDK/spi/src/ARM7/mic/mic.c \
	../lib/NitroSDK/spi/src/ARM7/mic/mic_irq.c \
	../lib/NitroSDK/spi/src/ARM7/mic/mic_sampling.c \
	../lib/NitroSDK/os/src/os_arena.c \
	../lib/NitroSDK/ctrdg/src/ctrdg.c \
	../lib/NitroSDK/ctrdg/src/ARM7/ctrdg.c \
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
	../lib/NitroSDK/snd/src/snd_work.c \
	../lib/NitroSDK/wm/src/ARM7/req_Disable.c \
	../lib/NitroSDK/wm/src/ARM7/req_Enable.c \
	../lib/NitroSDK/wm/src/ARM7/req_EndDCF.c \
	../lib/NitroSDK/wm/src/ARM7/req_Initialize.c \
	../lib/NitroSDK/wm/src/ARM7/req_SetDCFData.c \
	../lib/NitroSDK/wm/src/ARM7/req_SetEntry.c \
	../lib/NitroSDK/wm/src/ARM7/req_SetGameInfo.c \
	../lib/NitroSDK/wm/src/ARM7/req_SetMPData.c \
	../lib/NitroSDK/wm/src/ARM7/req_SetParentParam.c \
	../lib/NitroSDK/wm/src/ARM7/req_SetPowerSaveMode.c \
	../lib/NitroSDK/wm/src/ARM7/req_SetWEPKey.c \
	../lib/NitroSDK/wm/src/ARM7/req_StartDCF.c \
	../lib/NitroSDK/wm/src/ARM7/req_StartMP.c \
	../lib/NitroSDK/wm/src/ARM7/valarm_SetMPData.c \
	../lib/NitroSDK/wm/src/ARM7/wmsp_valarm.c \
	../lib/NitroSDK/wm/src/ARM7/wmsp_port.c \
	../lib/NitroSDK/rtc/src/ARM7/control.c \
	../lib/NitroSDK/rtc/src/ARM7/instruction.c \
	../lib/NitroSDK/snd/src/ARM7/snd_capture.c \
	../lib/NitroSDK/wm/src/ARM7/wmsp_wl_control.c \
	../lib/NitroSDK/exi/src/ARM7/gpio.c \
	../lib/NitroSDK/wm/src/ARM7/req_Disconnect.c \
	../lib/NitroSDK/wm/src/ARM7/req_End.c \
	../lib/NitroSDK/wm/src/ARM7/req_PowerOff.c \
	../lib/NitroSDK/wm/src/ARM7/req_PowerOn.c \
	../lib/NitroSDK/wm/src/ARM7/req_GetWirelessCounter.c \
	../lib/NitroSDK/wm/src/ARM7/req_InitWirelessCounter.c \
	../lib/NitroSDK/wm/src/ARM7/req_EndMP.c \
	../lib/NitroSDK/wm/src/ARM7/req_EndParent.c \
	../lib/NitroSDK/wm/src/ARM7/req_EndScan.c \
	../lib/NitroSDK/wm/src/ARM7/req_StartConnect.c \
	../lib/NitroSDK/wm/src/ARM7/req_StartParent.c \
	../lib/NitroSDK/rtc/src/ARM7/gpio.c \
	../lib/NitroSDK/card/src/ARM7/card_request.c \
	../lib/NitroSDK/wm/src/ARM7/req_MeasureChannel.c \
	../lib/NitroSDK/wm/src/ARM7/req_Reset.c \
	../lib/NitroSDK/wm/src/ARM7/req_StartScan.c \
	../lib/NitroSDK/os/src/os_alloc.c \
	../lib/NitroSDK/pad/src/ARM7/pad_xyButton.c \
	../lib/NitroSDK/snd/src/ARM7/snd_global.c \
	../lib/NitroSDK/snd/src/ARM7/snd_seq.c \
	../lib/NitroSDK/snd/src/snd_command.c \
	../lib/NitroSDK/os/src/os_valarm.c \
	../lib/NitroSDK/snd/src/snd_main.c \
	../lib/NitroSDK/wm/src/ARM7/wmsp_request.c \
	../lib/NitroSDK/wl_arm7/src/WlIntrTask.c \
	../lib/NitroSDK/wl_arm7/src/Flash.c \
	../lib/NitroSDK/wl_arm7/src/WlSys.c \
	../lib/NitroSDK/wl_arm7/src/ParamCmd.c \
	../lib/NitroSDK/wl_arm7/src/ApList.c \
	../lib/NitroSDK/wl_arm7/src/MLME.c \
	../lib/NitroSDK/wl_arm7/src/CAM.c \
	../lib/NitroSDK/wl_arm7/src/MA.c \
	../lib/NitroSDK/os/src/os_alarm.c \
	../lib/NitroSDK/wl_arm7/src/Diag.c \
	../lib/NitroSDK/wl_arm7/src/DevCmd.c \
	../lib/NitroSDK/card/src/ARM7/card_pullOut.c \
	../lib/NitroSDK/card/src/card_common.c \
	../lib/NitroSDK/card/src/card_rom.c \
	../lib/NitroSDK/wl_arm7/src/WlNic.c \
	../lib/NitroSDK/wl_arm7/src/TxCtrl.c \
	../lib/NitroSDK/wl_arm7/src/WlIntr.c \
	../lib/NitroSDK/wl_arm7/src/RxCtrl.c \
	../lib/NitroSDK/wl_arm7/src/WaitLoop.c \
	../lib/NitroSDK/wl_arm7/src/BufMan.c \
	../lib/NitroSDK/wl_arm7/src/TaskMan.c \
	../lib/NitroSDK/wl_arm7/src/WlCmdIf.c \
	../lib/NitroSDK/wm/src/ARM7/req_SetLifeTime.c \
	../lib/NitroSDK/wm/src/ARM7/req_SetMPParameter.c \
	../lib/NitroSDK/os/src/os_thread.c \
	../lib/NitroSDK/wm/src/ARM7/wmsp_indicate.c \
	../lib/NitroSDK/snd/src/ARM7/snd_exchannel.c \
	../lib/NitroSDK/card/src/card_spi.c \
	../lib/NitroSDK/wvr/src/ARM7/wvr.c \
	../lib/NitroSDK/snd/src/ARM7/snd_channel.c \
	../lib/NitroSDK/snd/src/snd_util.c \
	../lib/NitroSDK/wm/src/ARM7/wmsp_system.c \
	../lib/NitroSDK/fs/src/fs_file.c \
	../lib/NitroSDK/os/src/ARM7/os_terminate.c \
	../lib/NitroSDK/components/ichneumon/src/main.c \
	../lib/NitroSDK/init/src/ARM7/crt0.c
MWCFLAGS_C_EXTRA := -fp soft -sym on

include ../common.mk

WL_ARM7_C_OBJS := $(filter $(BUILD_DIR)/lib/NitroSDK/wl_arm7/%,$(LIB_C_OBJS))
$(WL_ARM7_C_OBJS): LIB_C_EXTRA_INCLUDES := -I$(WORK_DIR)/lib/include/nitro_wl/ARM7

WM_ARM7_C_OBJS := $(filter $(BUILD_DIR)/lib/NitroSDK/wm/src/ARM7/%,$(LIB_C_OBJS))
$(WM_ARM7_C_OBJS): BUILD_C_LIB := $(MW_COMPILE_LIB_NITROSDK) -I$(WORK_DIR)/lib/NitroSDK/wm/include/ARM7 -c -o

WVR_ARM7_C_OBJS := $(filter $(BUILD_DIR)/lib/NitroSDK/wvr/src/ARM7/%,$(LIB_C_OBJS))
$(WVR_ARM7_C_OBJS): BUILD_C_LIB := $(MW_COMPILE_LIB_NITROSDK) -I$(WORK_DIR)/lib/NitroSDK/wm/include -I$(WORK_DIR)/lib/NitroSDK/wm/include/ARM7 -c -o

$(BUILD_DIR)/lib/NitroSDK/ctrdg/src/ARM7/ctrdg_1.o: $(BUILD_DIR)/lib/NitroSDK/ctrdg/src/ARM7/ctrdg.o
	cp $< $@

$(BUILD_DIR)/lib/NitroSDK/rtc/src/ARM7/gpio_1.o: $(BUILD_DIR)/lib/NitroSDK/rtc/src/ARM7/gpio.o
	cp $< $@

tidy:
	$(RM) -r $(BUILD_DIR)

clean: tidy

all: $(SBIN) $(ELF)

compare: COMPARE := 1
compare: all
