## Common defines for ARM9 and ARM7 Makefiles ##

COMPARE ?= 1

default: all

PROJECT_ROOT := $(dir $(abspath $(lastword $(MAKEFILE_LIST))))

# Because mwldarm expects absolute paths to be WIN32 paths,
# all paths referring up from BUILD_DIR must be relative.
UNAME_S := $(shell uname -s)
ifeq ($(UNAME_S),Darwin)
WORK_DIR   := $(shell grealpath --relative-to $(CURDIR) $(PROJECT_ROOT))
else
WORK_DIR   := $(shell realpath --relative-to $(CURDIR) $(PROJECT_ROOT))
endif

$(shell mkdir -p $(BUILD_DIR))
ifeq ($(UNAME_S),Darwin)
BACK_REL   := $(shell grealpath --relative-to $(BUILD_DIR) $(CURDIR))
else
BACK_REL   := $(shell realpath --relative-to $(BUILD_DIR) $(CURDIR))
endif

# Recursive wildcard function
rwildcard=$(foreach d,$(wildcard $(1:=/*)),$(call rwildcard,$d,$2) $(filter $(subst *,%,$2),$d))

TOOLSDIR     := $(WORK_DIR)/tools

include $(WORK_DIR)/platform.mk
include $(WORK_DIR)/binutils.mk

# NitroSDK tools
#
# Per-library compiler pinning, following pokeplatinum, which pins each NitroSDK
# subproject separately rather than the tree as a whole.
#
# NitroSDK: retail's lib/ objects reproduce under mwcc 3.0-126, not the 3.0-137
# $(MWCCVER) names. The measurement is STD_TVSNPrintf: 543 words at 126 against
# 575 at 137, the extra words being a spilled `vlist`. version.h names CW_CC
# build 127, which does not exist in this toolchain (126 -> 131), and
# pokeplatinum pins NitroSDK at this same 2.0/sp1p2.
#
# An earlier version of this comment also cited gx_load3d's eight file-scope
# statics as laid out in retail's order by 126 and not by 137. That was WRONG
# and is retracted: 126 gives the wrong order too, and both builds give retail's
# once `-ipa file` is passed, which this rule does not yet do. The cause there
# was a missing flag, not the compiler build. See docs/MATCHING_TIPS.md.
#
# Everything else under lib/ -- DSE (Procyon/Chunsoft's audio engine), MSL_C,
# lib/src -- follows NitroSDK, by instruction rather than by measurement. It is
# INSENSITIVE to the build: all three regions match with those 36 objects at
# either 3.0-126 or 3.0-137, so the bytes do not choose. What they do choose is
# the optimisation level: at -O4,s, 32 checksums fail. Hence OPTFLAGS_LIB_OTHER
# stays -O4,p. Separate a library out here when evidence, not preference, says to.
MWCCVER_NITROSDK ?= 2.0/sp1p2
MWCCVER_LIB_OTHER ?= $(MWCCVER_NITROSDK)
# NitroDWC is pinned separately, and by measurement: compiling all 19 of its
# base/account/bm sources at every ds/2.0 pin in the toolchain and counting
# functions byte-identical to retail gives 97/77 at base and p2, 97/76 at p4
# through sp1p2, 99/73 at sp1p5 through sp2, and 99/72 at sp2p2 and later.
# Per file: dwc_common 1 differing -> 0, util_wifiidtool 2 -> 0, dwc_backup
# 2 -> 1. docs/THIRD_PARTY_LIBRARIES.md section 9a assumed 3.0-126 and never tested
# the alternative; pokeplatinum pins NitroDWC at 2.0/sp2p2 and the bytes agree
# with pokeplatinum. Flags are unchanged -- vendor's declared c_args already
# score best, see the same measurement.
MWCCVER_NITRODWC ?= 2.0/sp2p3
# NitroSystem is pinned separately too, following pokeplatinum, which passes
# mwrap_sdk 2.0/sp2 to the NitroSystem subproject -- distinct from the
# 2.0/sp1p2 it gives NitroSDK and NitroWiFi -- and does NOT pass
# sp1p3_conditionals, so NitroSystem gets neither -DSDK_PATCH3 nor
# -DSP1P3_BUG_FOR_CONDITIONAL_ASM_INSTRUCTIONS. metroskrew maps 2.0/sp2 to
# cc 3.0-136, against 3.0-126 for sp1p2; ld and as are the same at both.
MWCCVER_NITROSYSTEM ?= 2.0/sp2
MWAS_EXE      = $(TOOLSDIR)/mwccarm/$(MWCCVER)/mwasmarm.exe
ifneq ($(USE_METROSKREW),0)
  SKREWRAP     := $(abspath $(TOOLSDIR)/metroskrew/bin/skrewrap)
  SKREW_SDK     = $(TOOLSDIR)/metroskrew/share/metroskrew/sdk/ds/$(MWCCVER)
  skrew_ver     = $(patsubst $(1)-%.exe,%,$(shell cat $(SKREW_SDK)/$(1).exe.txt))
  MWCC          = $(SKREWRAP) mwccarm -wrap:ver $(call skrew_ver,mwccarm)
  SKREW_SDK_NITROSDK = $(TOOLSDIR)/metroskrew/share/metroskrew/sdk/ds/$(MWCCVER_NITROSDK)
  skrew_ver_nitrosdk = $(patsubst $(1)-%.exe,%,$(shell cat $(SKREW_SDK_NITROSDK)/$(1).exe.txt))
  MWCC_NITROSDK = $(SKREWRAP) mwccarm -wrap:ver $(call skrew_ver_nitrosdk,mwccarm)
  SKREW_SDK_LIB_OTHER = $(TOOLSDIR)/metroskrew/share/metroskrew/sdk/ds/$(MWCCVER_LIB_OTHER)
  skrew_ver_lib_other = $(patsubst $(1)-%.exe,%,$(shell cat $(SKREW_SDK_LIB_OTHER)/$(1).exe.txt))
  MWCC_LIB_OTHER = $(SKREWRAP) mwccarm -wrap:ver $(call skrew_ver_lib_other,mwccarm)
  SKREW_SDK_NITROSYSTEM = $(TOOLSDIR)/metroskrew/share/metroskrew/sdk/ds/$(MWCCVER_NITROSYSTEM)
  skrew_ver_nitrosystem = $(patsubst $(1)-%.exe,%,$(shell cat $(SKREW_SDK_NITROSYSTEM)/$(1).exe.txt))
  MWCC_NITROSYSTEM = $(SKREWRAP) mwccarm -wrap:ver $(call skrew_ver_nitrosystem,mwccarm)
  SKREW_SDK_NITRODWC = $(TOOLSDIR)/metroskrew/share/metroskrew/sdk/ds/$(MWCCVER_NITRODWC)
  skrew_ver_nitrodwc = $(patsubst $(1)-%.exe,%,$(shell cat $(SKREW_SDK_NITRODWC)/$(1).exe.txt))
  MWCC_NITRODWC = $(SKREWRAP) mwccarm -wrap:ver $(call skrew_ver_nitrodwc,mwccarm)
  MWAS          = $(SKREWRAP) mwasmarm -wrap:ver $(call skrew_ver,mwasmarm)
  MWLD          = $(SKREWRAP) mwldarm -wrap:ver $(call skrew_ver,mwldarm)
else
  MWCC          = $(WINE) $(TOOLSDIR)/mwccarm/$(MWCCVER)/mwccarm.exe
  MWCC_NITROSDK = $(WINE) $(TOOLSDIR)/mwccarm/$(MWCCVER_NITROSDK)/mwccarm.exe
  MWCC_LIB_OTHER = $(WINE) $(TOOLSDIR)/mwccarm/$(MWCCVER_LIB_OTHER)/mwccarm.exe
  MWCC_NITROSYSTEM = $(WINE) $(TOOLSDIR)/mwccarm/$(MWCCVER_NITROSYSTEM)/mwccarm.exe
  MWCC_NITRODWC = $(WINE) $(TOOLSDIR)/mwccarm/$(MWCCVER_NITRODWC)/mwccarm.exe
  MWAS          = $(WINE) $(TOOLSDIR)/mwccarm/$(MWCCVER)/mwasmarm.exe
  MWLD          = $(WINE) $(BACK_REL)/$(TOOLSDIR)/mwccarm/$(MWCCVER)/mwldarm.exe
endif
MAKEROM      := $(TOOLSDIR)/bin/makerom.exe
MAKELCF      := $(TOOLSDIR)/bin/makelcf.exe
MAKEBNR      := $(TOOLSDIR)/bin/makebanner.exe
NTRCOMP      := $(TOOLSDIR)/bin/ntrcomp.exe

export LM_LICENSE_FILE := $(TOOLSDIR)/mwccarm/license.dat

# Native tools
JSONPROC     := $(TOOLSDIR)/jsonproc/jsonproc$(EXE)
GFX          := $(TOOLSDIR)/nitrogfx/nitrogfx$(EXE)
FIXROM       := $(TOOLSDIR)/fixrom/fixrom$(EXE)
KNARC        := $(TOOLSDIR)/knarc/knarc$(EXE)
O2NARC       := $(TOOLSDIR)/o2narc/o2narc$(EXE)
MSGENC       := $(TOOLSDIR)/msgenc/msgenc$(EXE)
ASPATCH      := $(TOOLSDIR)/mwasmarm_patcher/mwasmarm_patcher$(EXE)
CSV2BIN      := $(TOOLSDIR)/csv2bin/csv2bin$(EXE)
MKFXCONST    := $(TOOLSDIR)/gen_fx_consts/gen_fx_consts$(EXE)
MOD123ENCRY  := $(TOOLSDIR)/mod123encry/mod123encry$(EXE)

NTRMERGE      := $(TOOLSDIR)/ntr_merge_elf/ntr_merge_elf.sh
ASM_PROCESSOR := $(TOOLSDIR)/asm_processor/compile.sh

NATIVE_TOOLS := \
	$(JSONPROC) \
	$(GFX) \
	$(FIXROM) \
	$(KNARC) \
	$(O2NARC) \
	$(MSGENC) \
	$(ASPATCH) \
	$(CSV2BIN) \
	$(MKFXCONST) \
	$(MOD123ENCRY)

TOOLDIRS := $(foreach tool,$(NATIVE_TOOLS),$(dir $(tool)))

# TODO: move to NitroSDK makefile
FX_CONST_H := $(WORK_DIR)/lib/include/nitro/fx/fx_const.h
PROJECT_CLEAN_TARGETS += $(FX_CONST_H)
$(FX_CONST_H): $(MKFXCONST) $(TOOLSDIR)/gen_fx_consts/fx_const.csv
	$(MKFXCONST) $@

# $(ALL_LIB_OBJS): $(FX_CONST_H)
# sdk9: $(ALL_LIB_OBJS)
# $(WORK_DIR)/include/global.h: $(FX_CONST_H) ;


PRECOMPILE_SRC := include/global.pch
PRECOMPILE_SRC_NITROSDK ?= lib/include/pch/nitro_pch.pch
PRECOMPILE_OBJ := $(BUILD_DIR)/precompile/global.mch
PRECOMPILE_OBJ_BASENAME := global.mch
PRECOMPILE_OBJ_DIR := $(dir $(PRECOMPILE_OBJ))
PRECOMPILE_DEPFILE := $(BUILD_DIR)/precompile/global.d

# A precompiled header is readable only by the build that wrote it: a 3.0-137
# global.mch aborts under 3.0-126 with "illegal precompiled header version", so
# lib/ needs its own. Built with $(MWCFLAGS), matching how the src pch is built.
PRECOMPILE_OBJ_NITROSDK := $(BUILD_DIR)/precompile_nitrosdk/global.mch
PRECOMPILE_OBJ_NITROSDK_DIR := $(dir $(PRECOMPILE_OBJ_NITROSDK))
PRECOMPILE_DEPFILE_NITROSDK := $(BUILD_DIR)/precompile_nitrosdk/global.d

PRECOMPILE_OBJ_NITROSYSTEM := $(BUILD_DIR)/precompile_nitrosystem/global.mch
PRECOMPILE_OBJ_NITROSYSTEM_DIR := $(dir $(PRECOMPILE_OBJ_NITROSYSTEM))
PRECOMPILE_OBJ_NITRODWC := $(BUILD_DIR)/precompile_nitrodwc/global.mch
PRECOMPILE_OBJ_NITRODWC_DIR := $(dir $(PRECOMPILE_OBJ_NITRODWC))
PRECOMPILE_OBJ_NITRODWC_UTIL := $(BUILD_DIR)/precompile_nitrodwc_util/global.mch
PRECOMPILE_OBJ_NITRODWC_UTIL_DIR := $(dir $(PRECOMPILE_OBJ_NITRODWC_UTIL))
PRECOMPILE_OBJ_DSE := $(BUILD_DIR)/precompile_dse/global.mch
PRECOMPILE_OBJ_DSE_DIR := $(dir $(PRECOMPILE_OBJ_DSE))
PRECOMPILE_DEPFILE_NITROSYSTEM := $(BUILD_DIR)/precompile_nitrosystem/global.d
PRECOMPILE_DEPFILE_NITRODWC := $(BUILD_DIR)/precompile_nitrodwc/global.d
PRECOMPILE_DEPFILE_NITRODWC_UTIL := $(BUILD_DIR)/precompile_nitrodwc_util/global.d
PRECOMPILE_DEPFILE_DSE := $(BUILD_DIR)/precompile_dse/global.d
PRECOMPILE_DEPFILES_LIB := $(PRECOMPILE_DEPFILE_NITROSDK) $(PRECOMPILE_DEPFILE_NITROSYSTEM) $(PRECOMPILE_DEPFILE_NITRODWC) $(PRECOMPILE_DEPFILE_NITRODWC_UTIL) $(PRECOMPILE_DEPFILE_DSE)

# Directories
NITROSDK_SRC_SUBDIRS      := os mi snd fs gx fx rtc math std cp pxi dgt spi ctrdg card cht wm wbt mb init syscall
NITROWIFI_SRC_SUBDIRS     := cps soc wcm stubs/md5
NITRODWC_SRC_SUBDIRS      := base account bm ac auth util gs/serverbrowsing gs gs/gt2 gs/gstats gs/common gs/gp gs/qr2 gs/natneg gs/ghttp
NITROSYSTEM_SRC_SUBDIRS   := fnd g2d snd

LIB_SUBDIRS               := DSE NitroSDK MSL_C NitroDWC NitroWiFi NitroCrypto NitroSystem Runtime Mathlib MSL_Extras
SRC_SUBDIR                := src
ASM_SUBDIR                := asm ovy00_vendor
LIB_SRC_SUBDIR            := lib/src $(LIB_SUBDIRS:%=lib/%/src) $(NITROSDK_SRC_SUBDIRS:%=lib/NitroSDK/%/src) $(NITROWIFI_SRC_SUBDIRS:%=lib/NitroWiFi/%/src) $(NITRODWC_SRC_SUBDIRS:%=lib/NitroDWC/%/src) $(NITROSYSTEM_SRC_SUBDIRS:%=lib/NitroSystem/%/src)
LIB_ASM_SUBDIR            := lib/asm $(LIB_SUBDIRS:%=lib/%/asm) $(NITROSDK_SRC_SUBDIRS:%=lib/NitroSDK/%/asm) $(NITROWIFI_SRC_SUBDIRS:%=lib/NitroWiFi/%/asm) $(NITRODWC_SRC_SUBDIRS:%=lib/NitroDWC/%/asm) $(NITROSYSTEM_SRC_SUBDIRS:%=lib/NitroSystem/%/asm)
ALL_SUBDIRS               := $(SRC_SUBDIR) $(ASM_SUBDIR) $(LIB_SRC_SUBDIR) $(LIB_ASM_SUBDIR)

SRC_BUILDDIR              := $(addprefix $(BUILD_DIR)/,$(SRC_SUBDIR))
ASM_BUILDDIR              := $(addprefix $(BUILD_DIR)/,$(ASM_SUBDIR))
LIB_SRC_BUILDDIR          := $(addprefix $(BUILD_DIR)/,$(LIB_SRC_SUBDIR))
LIB_ASM_BUILDDIR          := $(addprefix $(BUILD_DIR)/,$(LIB_ASM_SUBDIR))

LIB_SRC_PREFIX            ?=
LIB_C_SRCS_LIST           ?=
C_SRCS                    := $(call rwildcard,src,*.c)
ASM_SRCS                  := $(foreach dname,$(ASM_SUBDIR),$(wildcard $(dname)/*.s))
GLOBAL_ASM_SRCS           != grep -rl 'GLOBAL_ASM(' $(C_SRCS)
LIB_C_SRCS                := $(if $(LIB_C_SRCS_LIST),$(LIB_C_SRCS_LIST),$(foreach dname,$(LIB_SRC_SUBDIR),$(wildcard $(dname)/*.c)))
LIB_ASM_SRCS              := $(foreach dname,$(LIB_ASM_SUBDIR),$(wildcard $(dname)/*.s))
ALL_SRCS                  := $(C_SRCS) $(ASM_SRCS) $(GLOBAL_ASM_SRCS) $(LIB_C_SRCS) $(LIB_ASM_SRCS)

C_OBJS                    = $(C_SRCS:%.c=$(BUILD_DIR)/%.o)
ASM_OBJS                  = $(ASM_SRCS:%.s=$(BUILD_DIR)/%.o)
GLOBAL_ASM_OBJS           = $(GLOBAL_ASM_SRCS:%.c=$(BUILD_DIR)/%.o)
LIB_C_OBJS                = $(LIB_C_SRCS:$(LIB_SRC_PREFIX)%.c=$(BUILD_DIR)/%.o)
LIB_ASM_OBJS              = $(LIB_ASM_SRCS:%.s=$(BUILD_DIR)/%.o)
ALL_GAME_OBJS             = $(C_OBJS) $(ASM_OBJS) $(GLOBAL_ASM_OBJS)
ALL_LIB_OBJS              = $(LIB_C_OBJS) $(LIB_ASM_OBJS) $(EXTRA_LIB_OBJS)
ALL_OBJS                  = $(ALL_GAME_OBJS) $(ALL_LIB_OBJS)

NITROWIFI_C_OBJS          := $(filter $(BUILD_DIR)/lib/NitroWiFi/%,$(LIB_C_OBJS))
NITRODWC_C_OBJS           := $(filter $(BUILD_DIR)/lib/NitroDWC/%,$(LIB_C_OBJS))
NITRODWC_GS_C_OBJS        := $(filter $(BUILD_DIR)/lib/NitroDWC/gs/%,$(NITRODWC_C_OBJS))
NITRODWC_UTIL_C_OBJS      := $(filter $(BUILD_DIR)/lib/NitroDWC/util/%,$(NITRODWC_C_OBJS))
NITROSYSTEM_C_OBJS        := $(filter $(BUILD_DIR)/lib/NitroSystem/%,$(LIB_C_OBJS))

$(ALL_LIB_OBJS): DEFINES = $(GLB_DEFINES) -DSDK_4M
$(NITROWIFI_C_OBJS): DEFINES = $(GLB_DEFINES) -DSDK_4M -DSDK_CW -DSDK_CW_FORCE_EXPORT_SUPPORT -DNNS_FINALROM
$(NITROSYSTEM_C_OBJS): DEFINES = $(GLB_DEFINES) -DSDK_4M -DSDK_CW -DSDK_CW_FORCE_EXPORT_SUPPORT -DNNS_FINALROM
$(NITRODWC_C_OBJS): DEFINES = $(GLB_DEFINES) -DSDK_4M -DSDK_CW -DSDK_CW_FORCE_EXPORT_SUPPORT -DNNS_FINALROM -D_NITRO -DNDEBUG
$(NITRODWC_GS_C_OBJS): DEFINES = $(GLB_DEFINES) -DSDK_4M -DSDK_CW -DSDK_CW_FORCE_EXPORT_SUPPORT -DNNS_FINALROM -D_NITRO -DNDEBUG -DDWC_GAMESPYSDK_BUILD
$(NITRODWC_UTIL_C_OBJS): MWCFLAGS_C_EXTRA += -char unsigned -bool on
$(PRECOMPILE_OBJ_NITROSDK) $(PRECOMPILE_OBJ_NITROSYSTEM) $(PRECOMPILE_OBJ_NITRODWC) $(PRECOMPILE_OBJ_NITRODWC_UTIL): DEFINES = $(GLB_DEFINES) -DSDK_4M -DSDK_CW -DSDK_CW_FORCE_EXPORT_SUPPORT
$(PRECOMPILE_OBJ_DSE): DEFINES = $(GLB_DEFINES) -DSDK_4M
$(PRECOMPILE_OBJ_NITRODWC_UTIL): MWCFLAGS_C_EXTRA = -char unsigned -bool on

ALL_BUILDDIRS             := $(sort $(ALL_BUILDDIRS) $(foreach obj,$(ALL_OBJS),$(dir $(obj))))

NEF               := $(BUILD_DIR)/$(NEFNAME).nef
ELF               := $(NEF:%.nef=%.elf)
LCF               := $(NEF:%.nef=%.lcf)
RESPONSE          := $(NEF:%.nef=%.response)
SBIN              := $(NEF:%.nef=%.sbin)
XMAP              := $(NEF).xMAP

EXCCFLAGS         := -Cpp_exceptions off

MWCFLAGS           = $(DEFINES) -enum min -lang c99 $(EXCCFLAGS) -gccext,on -proc $(PROC) -msgstyle gcc -gccinc -i ./include -i ./include/library -i $(WORK_DIR)/files -I$(WORK_DIR)/lib/include -interworking -inline on,noauto -char signed -W all -W pedantic -W noimpl_signedunsigned -W noimplicitconv -W nounusedarg -W nomissingreturn -W error
MWCFLAGS_C_EXTRA  ?=
MWCFLAGS_DSE       = $(DEFINES) -enum int -lang c99 $(EXCCFLAGS) -gccext,on -proc $(PROC) -msgstyle gcc -gccinc -I$(WORK_DIR)/lib/include -interworking -inline on,noauto -char signed -W all -W pedantic -W noimpl_signedunsigned -W noimplicitconv -W nounusedarg -W nomissingreturn -W error -stdinc $(MWCFLAGS_C_EXTRA)
MWCFLAGS_MSL       = $(DEFINES) -enum int -lang c99 $(EXCCFLAGS) -gccext,on -proc $(PROC) -msgstyle gcc -gccinc -I$(WORK_DIR)/lib/include -interworking -inline on,noauto -char signed -W all -W pedantic -W noimpl_signedunsigned -W noimplicitconv -W nounusedarg -W nomissingreturn -W error -stdinc $(MWCFLAGS_C_EXTRA)
MWCFLAGS_NITROSDK  = $(DEFINES) -DSDK_PATCH3 -DSDK_PATCH4 -DSP1P3_BUG_FOR_CONDITIONAL_ASM_INSTRUCTIONS -enum int -lang c99 $(EXCCFLAGS) -gccext,on -proc $(PROC) -msgstyle gcc -gccinc -I$(WORK_DIR)/lib/include -interworking -inline on,noauto -char signed -nosyspath -stdinc $(MWCFLAGS_C_EXTRA)

MWCFLAGS_NITROSYSTEM = $(DEFINES) -enum int -lang c99 $(EXCCFLAGS) -gccext,on -proc $(PROC) -msgstyle gcc -gccinc -I$(WORK_DIR)/lib/include -interworking -inline on,noauto -char signed -nosyspath -stdinc
MWASFLAGS          = $(DEFINES) -proc $(PROC_S) -gccinc -i . -i ./include -i $(WORK_DIR)/asm/include -i $(WORK_DIR)/files -i $(WORK_DIR)/lib/asm/include -i $(WORK_DIR)/lib/syscall/asm/include -I$(WORK_DIR)/lib/include -DSDK_ASM
MWLDFLAGS         := -proc $(PROC) -nopic -nopid -interworking -map closure,unused -symtab sort -m _start -msgstyle gcc
ARFLAGS           := rcS

# The foreach iterates through all library folders defined in LIB_SUBDIRS
# and generates the relevant includes
# e.g. -I$(WORK_DIR)/lib/NitroSDK/include -I$(WORK_DIR)/lib/NitroSystem/include
LIBRARY_INCLUDE_FLAGS := -I$(WORK_DIR)/lib/msl/include/MSL_C $(foreach dname,$(LIB_SUBDIRS),-I$(WORK_DIR)/lib/$(dname)/include)

SRC_INCLUDE_FLAGS := -i ./include -i ./include/library -i $(WORK_DIR)/files $(LIBRARY_INCLUDE_FLAGS)
SDK_INCLUDE_FLAGS := $(LIBRARY_INCLUDE_FLAGS)

MW_COMPILE_SRC_BASE = $(MWCC) $(OPTFLAGS) $(MWCFLAGS) $(SRC_INCLUDE_FLAGS)
MW_COMPILE_SRC = $(MW_COMPILE_SRC_BASE) -i $(PRECOMPILE_OBJ_DIR) -prefix $(PRECOMPILE_OBJ_BASENAME)
OPTFLAGS_LIB_OTHER ?= $(OPTFLAGS_SDK)
pch_flags = $(filter-out $(filter-out -DSDK_%,$(filter -D%,$(1))),$(1))
MW_COMPILE_LIB_DSE_BASE = $(MWCC_LIB_OTHER) $(OPTFLAGS_LIB_OTHER) $(MWCFLAGS_DSE) $(LIBRARY_INCLUDE_FLAGS)
MW_COMPILE_LIB_DSE = $(MW_COMPILE_LIB_DSE_BASE) -i $(PRECOMPILE_OBJ_DSE_DIR) -prefix $(PRECOMPILE_OBJ_BASENAME)
MW_COMPILE_DSE_PRECOMPILE = $(call pch_flags,$(MW_COMPILE_LIB_DSE_BASE))
MW_COMPILE_LIB_MSL_BASE = $(MWCC_LIB_OTHER) $(OPTFLAGS_LIB_OTHER) $(MWCFLAGS_MSL) $(LIBRARY_INCLUDE_FLAGS)
MW_COMPILE_LIB_MSL = $(MW_COMPILE_LIB_MSL_BASE)
MW_COMPILE_LIB_NITROSDK_BASE = $(MWCC_NITROSDK) $(OPTFLAGS_SDK) $(MWCFLAGS_NITROSDK) $(LIBRARY_INCLUDE_FLAGS) -ipa file
MW_COMPILE_LIB_NITROSDK = $(MW_COMPILE_LIB_NITROSDK_BASE) -i $(PRECOMPILE_OBJ_NITROSDK_DIR) -prefix $(PRECOMPILE_OBJ_BASENAME)
MW_COMPILE_NITROSDK_PRECOMPILE = $(call pch_flags,$(MW_COMPILE_LIB_NITROSDK_BASE))
MW_COMPILE_NITROSYSTEM_PRECOMPILE = $(call pch_flags,$(MW_COMPILE_LIB_NITROSYSTEM_BASE))
MW_COMPILE_LIB_NITROSYSTEM_BASE = $(MWCC_NITROSYSTEM) $(OPTFLAGS_SDK) $(MWCFLAGS_NITROSYSTEM) $(LIBRARY_INCLUDE_FLAGS) -ipa file
MW_COMPILE_LIB_NITROSYSTEM = $(MW_COMPILE_LIB_NITROSYSTEM_BASE) -i $(PRECOMPILE_OBJ_NITROSYSTEM_DIR) -prefix $(PRECOMPILE_OBJ_BASENAME)
MW_COMPILE_NITRODWC_PRECOMPILE = $(call pch_flags,$(MW_COMPILE_LIB_NITRODWC_BASE))
MW_COMPILE_LIB_NITRODWC_BASE = $(MWCC_NITRODWC) $(OPTFLAGS_SDK) $(MWCFLAGS_NITROSDK) $(LIBRARY_INCLUDE_FLAGS) -ipa file
MW_COMPILE_LIB_NITRODWC = $(MW_COMPILE_LIB_NITRODWC_BASE) -i $(PRECOMPILE_OBJ_NITRODWC_DIR) -prefix $(PRECOMPILE_OBJ_BASENAME)
MW_COMPILE_LIB_NITRODWC_UTIL = $(MW_COMPILE_LIB_NITRODWC_BASE) -i $(PRECOMPILE_OBJ_NITRODWC_UTIL_DIR) -prefix $(PRECOMPILE_OBJ_BASENAME)
MW_COMPILE_SRC_PRECOMPILE = $(MW_COMPILE_SRC_BASE)

MW_ASSEMBLE = $(MWAS) $(MWASFLAGS)

export MWCIncludes := lib/include

LSF               := $(addsuffix .lsf,$(NEFNAME))
ifneq ($(LSF),)
OVERLAYS          := $(shell $(GREP) -o "^Overlay \w+" $(LSF) | cut -d' ' -f2)
else
OVERLAYS          :=
endif

# Make sure build directories exist before compiling anything
DUMMY := $(shell mkdir -p $(ALL_BUILDDIRS) $(PRECOMPILE_OBJ_DIR) $(PRECOMPILE_OBJ_NITROSDK_DIR) $(PRECOMPILE_OBJ_NITRODWC_DIR) $(PRECOMPILE_OBJ_NITRODWC_UTIL_DIR) $(PRECOMPILE_OBJ_NITROSYSTEM_DIR) $(PRECOMPILE_OBJ_DSE_DIR))

.SECONDARY:
.SECONDEXPANSION:
.DELETE_ON_ERROR:
.PHONY: all tidy clean tools clean-tools $(TOOLDIRS)
.PRECIOUS: $(SBIN)
.NOTPARALLEL:

.PHONY: $(MWAS_EXE)
$(MWAS_EXE):
	$(ASPATCH) -q $@

ifeq ($(NODEP),)
  ifneq ($(WINPATH),)
    PROJECT_ROOT_NT := $(shell $(WINPATH) -w $(PROJECT_ROOT) | $(SED) 's/\\/\//g')
    define fixdep
      $(SED) -i 's/\r//g; s/\\/\//g; s/\/$$/\\/g; s#$(PROJECT_ROOT_NT)#$(PROJECT_ROOT)#g' $(1)
      touch -r $(1:%.d=%.o) $(1)
    endef
    define fixdep_precompile
      $(SED) -i 's/\r//g; s/\\/\//g; s/\/$$/\\/g; s#$(PROJECT_ROOT_NT)#$(PROJECT_ROOT)#g' $(1)
      touch -r $(1:%.d=%.mch) $(1)
    endef
  else
    define fixdep
      $(SED) -i 's/\r//g; s/\\/\//g; s/\/$$/\\/g' $(1)
      touch -r $(1:%.d=%.o) $(1)
    endef
    define fixdep_precompile
      $(SED) -i 's/\r//g; s/\\/\//g; s/\/$$/\\/g' $(1)
      touch -r $(1:%.d=%.mch) $(1)
    endef
  endif
  DEPFLAGS := -gccdep -MD
  DEPFILES := $(ALL_OBJS:%.o=%.d)
  MW_COMPILE_SRC += $(DEPFLAGS)
  MW_COMPILE_SRC_PRECOMPILE += $(DEPFLAGS)
  MW_COMPILE_NITROSDK_PRECOMPILE += $(DEPFLAGS)
  MW_COMPILE_NITROSYSTEM_PRECOMPILE += $(DEPFLAGS)
  MW_COMPILE_NITRODWC_PRECOMPILE += $(DEPFLAGS)
  MW_COMPILE_DSE_PRECOMPILE += $(DEPFLAGS)
MW_COMPILE_LIB_NITROSDK += $(DEPFLAGS)
MW_COMPILE_LIB_NITROSYSTEM += $(DEPFLAGS)
MW_COMPILE_LIB_NITRODWC += $(DEPFLAGS)
MW_COMPILE_LIB_NITRODWC_UTIL += $(DEPFLAGS)
MW_COMPILE_LIB_DSE += $(DEPFLAGS)
MW_COMPILE_LIB_MSL += $(DEPFLAGS)
  $(GLOBAL_ASM_OBJS): BUILD_C_SRC := $(ASM_PROCESSOR) "$(MW_COMPILE_SRC)" "$(MW_ASSEMBLE)"
  BUILD_C_SRC ?= $(MW_COMPILE_SRC) -c -o
  BUILD_C_LIB = $(error $@: no compile section in common.mk for this library)
# Same target-specific-variable idiom as $(GLOBAL_ASM_OBJS) above, and it has to
# sit here because BUILD_C_LIB is assigned after DEPFLAGS are folded in.
NITROSDK_C_OBJS := $(filter $(BUILD_DIR)/lib/NitroSDK/%,$(LIB_C_OBJS))
$(NITROSDK_C_OBJS): DEFINES = $(GLB_DEFINES) -DSDK_4M -DSDK_CW -DSDK_CW_FORCE_EXPORT_SUPPORT
$(NITROSDK_C_OBJS): BUILD_C_LIB := $(MW_COMPILE_LIB_NITROSDK) -c -o
$(NITROWIFI_C_OBJS): BUILD_C_LIB := $(MW_COMPILE_LIB_NITROSDK) -c -o
$(NITROSYSTEM_C_OBJS): BUILD_C_LIB := $(MW_COMPILE_LIB_NITROSYSTEM) -c -o
$(NITRODWC_C_OBJS): BUILD_C_LIB := $(MW_COMPILE_LIB_NITRODWC) -I$(WORK_DIR)/lib/NitroDWC/include/base -I$(WORK_DIR)/lib/NitroDWC/include/gs -I$(WORK_DIR)/lib/NitroDWC/include/util -c -o
$(NITRODWC_UTIL_C_OBJS): BUILD_C_LIB := $(MW_COMPILE_LIB_NITRODWC_UTIL) -I$(WORK_DIR)/lib/NitroDWC/include/base -I$(WORK_DIR)/lib/NitroDWC/include/gs -I$(WORK_DIR)/lib/NitroDWC/include/util -c -o
DSE_C_OBJS := $(filter $(BUILD_DIR)/lib/DSE/%,$(LIB_C_OBJS))
$(DSE_C_OBJS): BUILD_C_LIB := $(MW_COMPILE_LIB_DSE) -c -o
MSL_C_OBJS := $(filter $(BUILD_DIR)/lib/MSL_C/%,$(LIB_C_OBJS))
$(MSL_C_OBJS): BUILD_C_LIB := $(MW_COMPILE_LIB_MSL) -c -o

ifeq ($(LIB_C_SRCS_LIST),)
$(BUILD_DIR)/lib/NitroSDK/snd/src/snd_util.o: BUILD_C_LIB := $(subst -ipa file,,$(MW_COMPILE_LIB_NITROSDK)) -c -o
endif

WM_ARM7_C_OBJS := $(filter $(BUILD_DIR)/lib/NitroSDK/wm/src/ARM7/%,$(LIB_C_OBJS))
$(WM_ARM7_C_OBJS): BUILD_C_LIB := $(MW_COMPILE_LIB_NITROSDK) -I$(WORK_DIR)/lib/NitroSDK/wm/include/ARM7 -c -o

WVR_ARM7_C_OBJS := $(filter $(BUILD_DIR)/lib/NitroSDK/wvr/src/ARM7/%,$(LIB_C_OBJS))
$(WVR_ARM7_C_OBJS): BUILD_C_LIB := $(MW_COMPILE_LIB_NITROSDK) -I$(WORK_DIR)/lib/NitroSDK/wm/include -I$(WORK_DIR)/lib/NitroSDK/wm/include/ARM7 -c -o

$(PRECOMPILE_DEPFILE):
$(PRECOMPILE_DEPFILES_LIB):
$(DEPFILES):

$(PRECOMPILE_OBJ): $(PRECOMPILE_SRC) $(FX_CONST_H)
	$(MW_COMPILE_SRC_PRECOMPILE) $(PRECOMPILE_SRC) -precompile $(PRECOMPILE_OBJ)
	@$(call fixdep_precompile,$(PRECOMPILE_DEPFILE))

$(BUILD_DIR)/src/%.o: src/%.c $(PRECOMPILE_OBJ)
$(BUILD_DIR)/src/%.o: src/%.c $(BUILD_DIR)/src/%.d $(PRECOMPILE_OBJ)
	$(BUILD_C_SRC) $@ $<
	@$(call fixdep,$(BUILD_DIR)/src/$*.d)

# The prerequisite this replaces was $(NITRO_PRECOMPILE_OBJ), which is assigned
# nowhere in the tree -- so the lib rule has had no pch prerequisite at all.
$(PRECOMPILE_OBJ_NITROSDK): $(PRECOMPILE_SRC_NITROSDK) $(FX_CONST_H)
	$(MW_COMPILE_NITROSDK_PRECOMPILE) $(PRECOMPILE_SRC_NITROSDK) -precompile $(PRECOMPILE_OBJ_NITROSDK)
	@$(call fixdep_precompile,$(PRECOMPILE_DEPFILE_NITROSDK))

$(PRECOMPILE_OBJ_NITROSYSTEM): $(PRECOMPILE_SRC_NITROSDK) $(FX_CONST_H)
	$(MW_COMPILE_NITROSYSTEM_PRECOMPILE) $(PRECOMPILE_SRC_NITROSDK) -precompile $(PRECOMPILE_OBJ_NITROSYSTEM)
	@$(call fixdep_precompile,$(PRECOMPILE_DEPFILE_NITROSYSTEM))

$(PRECOMPILE_OBJ_NITRODWC): $(PRECOMPILE_SRC_NITROSDK) $(FX_CONST_H)
	$(MW_COMPILE_NITRODWC_PRECOMPILE) $(PRECOMPILE_SRC_NITROSDK) -precompile $(PRECOMPILE_OBJ_NITRODWC)
	@$(call fixdep_precompile,$(PRECOMPILE_DEPFILE_NITRODWC))

$(PRECOMPILE_OBJ_NITRODWC_UTIL): $(PRECOMPILE_SRC_NITROSDK) $(FX_CONST_H)
	$(MW_COMPILE_NITRODWC_PRECOMPILE) $(PRECOMPILE_SRC_NITROSDK) -precompile $(PRECOMPILE_OBJ_NITRODWC_UTIL)
	@$(call fixdep_precompile,$(PRECOMPILE_DEPFILE_NITRODWC_UTIL))

$(PRECOMPILE_OBJ_DSE): $(PRECOMPILE_SRC_NITROSDK) $(FX_CONST_H)
	$(MW_COMPILE_DSE_PRECOMPILE) $(PRECOMPILE_SRC_NITROSDK) -precompile $(PRECOMPILE_OBJ_DSE)
	@$(call fixdep_precompile,$(PRECOMPILE_DEPFILE_DSE))

$(BUILD_DIR)/lib/%.o: $(LIB_SRC_PREFIX)lib/%.c
$(NITROSDK_C_OBJS) $(NITROWIFI_C_OBJS): $(PRECOMPILE_OBJ_NITROSDK)
$(NITROSYSTEM_C_OBJS): $(PRECOMPILE_OBJ_NITROSYSTEM)
$(filter-out $(NITRODWC_UTIL_C_OBJS),$(NITRODWC_C_OBJS)): $(PRECOMPILE_OBJ_NITRODWC)
$(NITRODWC_UTIL_C_OBJS): $(PRECOMPILE_OBJ_NITRODWC_UTIL)
$(DSE_C_OBJS): $(PRECOMPILE_OBJ_DSE)
$(BUILD_DIR)/lib/%.o: $(LIB_SRC_PREFIX)lib/%.c $(BUILD_DIR)/lib/%.d
	$(BUILD_C_LIB) $@ $< -I$(dir $<) -I$(dir $<)../include -I$(dir $<)../../include -I$(WORK_DIR)/lib/include/nitro_wl/ARM7
	@$(call fixdep,$(BUILD_DIR)/lib/$*.d)

$(BUILD_DIR)/%.o: %.s
$(BUILD_DIR)/%.o: %.s $(BUILD_DIR)/%.d
	$(MWAS) $(MWASFLAGS) -I$(dir $<) $(DEPFLAGS) -o $@ $<
	@$(call fixdep,$(BUILD_DIR)/$*.d)

include $(wildcard $(DEPFILES))
-include $(PRECOMPILE_DEPFILE)
-include $(PRECOMPILE_DEPFILES_LIB)
else
$(GLOBAL_ASM_OBJS): BUILD_C := $(ASM_PROCESSOR) "$(MW_COMPILE)" "$(MW_ASSEMBLE)"
BUILD_C ?= $(MW_COMPILE) -c -o

$(BUILD_DIR)/%.o: %.c
	$(BUILD_C) $@ $<

$(BUILD_DIR)/%.o: %.s
	$(MWAS) $(MWASFLAGS) -o $@ $<
endif

$(NATIVE_TOOLS): tools

tools: $(TOOLDIRS) $(MWAS_EXE)

$(TOOLDIRS):
	@$(MAKE) -C $@

clean-tools:
	$(foreach tool,$(TOOLDIRS),$(MAKE) -C $(tool) clean;)

$(LCF): $(LSF) $(LCF_TEMPLATE)
	$(NITROWINE) $(MAKELCF) $(MAKELCF_FLAGS) $^ $@
ifeq ($(PROC),arm946e)
	$(SED) -i '1i KEEP_SECTION\n{\n\t.exceptix\n}' $@
else
	$(SED) -i '/\} > check\.WORKRAM/a SDK_SUBPRIV_ARENA_LO = SDK_SUBPRIV_ARENA_LO;' $@
endif

RESPONSE_TEMPLATE    := $(PROJECT_ROOT)/mwldarm.response.template
RESPONSE_TEMPLATE_NT := $(PROJECT_ROOT_NT)/mwldarm.response.template

$(RESPONSE): $(LSF) $(RESPONSE_TEMPLATE)
	$(NITROWINE) $(MAKELCF) $(MAKELCF_FLAGS) $< $(RESPONSE_TEMPLATE_NT) $@

# Locate crt0.o
ifeq ($(LIB_C_SRCS_LIST),)
CRT0_OBJ := lib/NitroSDK/init/src/crt0.o
else
CRT0_OBJ := lib/NitroSDK/init/src/ARM7/crt0.o
endif

$(NEF): $(LCF) $(RESPONSE) $(ALL_OBJS)
	cd $(BUILD_DIR) && LM_LICENSE_FILE=$(BACK_REL)/$(LM_LICENSE_FILE) $(MWLD) $(MWLDFLAGS) $(LIBS) -o $(BACK_REL)/$(NEF) $(LCF:$(BUILD_DIR)/%=%) @$(RESPONSE:$(BUILD_DIR)/%=%) $(CRT0_OBJ)

.INTERMEDIATE: $(BUILD_DIR)/obj.list

$(SBIN): build/%.sbin: build/%.nef
ifeq ($(COMPARE),1)
	$(SHA1SUM) --quiet -c $*.sha1
endif

$(ELF): %.elf: %.nef
	$(NTRMERGE) $*

print-% : ; $(info $* is a $(flavor $*) variable set to [$($*)]) @true
