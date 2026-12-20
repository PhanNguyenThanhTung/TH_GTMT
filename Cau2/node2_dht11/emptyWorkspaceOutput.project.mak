####################################################################
# Automatically-generated file. Do not edit!                       #
# Makefile Version 16                                              #
####################################################################

BASE_SDK_PATH = /home/artorius/SimplicityStudio/SDKs/gecko_sdk
BASE_PKG_PATH = /home/artorius/.silabs/slt/installs
UNAME:=$(shell $(POSIX_TOOL_PATH)uname -s | $(POSIX_TOOL_PATH)sed -e 's/^\(CYGWIN\).*/\1/' | $(POSIX_TOOL_PATH)sed -e 's/^\(MINGW\).*/\1/')
ifeq ($(UNAME),MINGW)
# Translate "C:/super" into "/C/super" for MinGW make.
SDK_PATH := /$(shell $(POSIX_TOOL_PATH)echo $(BASE_SDK_PATH) | sed s/://)
PKG_PATH := /$(shell $(POSIX_TOOL_PATH)echo $(BASE_PKG_PATH) | sed s/://)
endif
SDK_PATH ?= $(BASE_SDK_PATH)
PKG_PATH ?= $(BASE_PKG_PATH)
COPIED_SDK_PATH ?= gecko_sdk_4.5.1

# This uses the explicit build rules below
PROJECT_SOURCE_FILES =

C_SOURCE_FILES   += $(filter %.c, $(PROJECT_SOURCE_FILES))
CXX_SOURCE_FILES += $(filter %.cpp, $(PROJECT_SOURCE_FILES))
CXX_SOURCE_FILES += $(filter %.cc, $(PROJECT_SOURCE_FILES))
ASM_SOURCE_FILES += $(filter %.s, $(PROJECT_SOURCE_FILES))
ASM_SOURCE_FILES += $(filter %.S, $(PROJECT_SOURCE_FILES))
LIB_FILES        += $(filter %.a, $(PROJECT_SOURCE_FILES))

C_DEFS += \
 '-DEFR32MG21A020F1024IM32=1' \
 '-DSL_COMPONENT_CATALOG_PRESENT=1'

ASM_DEFS += \
 '-DEFR32MG21A020F1024IM32=1' \
 '-DSL_COMPONENT_CATALOG_PRESENT=1'

INCLUDES += \
 -Iconfig \
 -Iautogen \
 -I$(SDK_PATH)/platform/Device/SiliconLabs/EFR32MG21/Include \
 -I$(SDK_PATH)/app/common/util/app_log \
 -I$(SDK_PATH)/app/common/util/app_timer \
 -I$(SDK_PATH)/platform/common/inc \
 -I$(SDK_PATH)/hardware/board/inc \
 -I$(SDK_PATH)/platform/CMSIS/Core/Include \
 -I$(SDK_PATH)/platform/emdrv/dmadrv/inc \
 -I$(SDK_PATH)/platform/middleware/glib/dmd \
 -I$(SDK_PATH)/platform/middleware/glib \
 -I$(SDK_PATH)/platform/emdrv/common/inc \
 -I$(SDK_PATH)/platform/emlib/inc \
 -I$(SDK_PATH)/platform/middleware/glib/glib \
 -I$(SDK_PATH)/platform/service/iostream/inc \
 -I$(SDK_PATH)/hardware/driver/memlcd/src/ls013b7dh06 \
 -I$(SDK_PATH)/hardware/driver/memlcd/inc \
 -I$(SDK_PATH)/hardware/driver/memlcd/inc/memlcd_usart \
 -I$(SDK_PATH)/platform/service/power_manager/inc \
 -I$(SDK_PATH)/platform/common/toolchain/inc \
 -I$(SDK_PATH)/platform/service/sleeptimer/inc \
 -I$(SDK_PATH)/platform/service/udelay/inc

GROUP_START =-Wl,--start-group
GROUP_END =-Wl,--end-group

PROJECT_LIBS = \
 -lgcc \
 -lc \
 -lm \
 -lnosys

LIBS += $(GROUP_START) $(PROJECT_LIBS) $(GROUP_END)

LIB_FILES += $(filter %.a, $(PROJECT_LIBS))

C_FLAGS += \
 -mcpu=cortex-m33 \
 -mthumb \
 -mfpu=fpv5-sp-d16 \
 -mfloat-abi=hard \
 -std=c99 \
 -mcmse \
 -Wall \
 -Wextra \
 -Os \
 -fdata-sections \
 -ffunction-sections \
 -fomit-frame-pointer \
 -imacros sl_gcc_preinclude.h \
 --specs=nano.specs \
 -g

CXX_FLAGS += \
 -mcpu=cortex-m33 \
 -mthumb \
 -mfpu=fpv5-sp-d16 \
 -mfloat-abi=hard \
 -std=c++11 \
 -fno-rtti \
 -fno-exceptions \
 -mcmse \
 -Wall \
 -Wextra \
 -Os \
 -fdata-sections \
 -ffunction-sections \
 -fomit-frame-pointer \
 -imacros sl_gcc_preinclude.h \
 --specs=nano.specs \
 -g

ASM_FLAGS += \
 -mcpu=cortex-m33 \
 -mthumb \
 -mfpu=fpv5-sp-d16 \
 -mfloat-abi=hard \
 -imacros sl_gcc_preinclude.h \
 -x assembler-with-cpp

LD_FLAGS += \
 -mcpu=cortex-m33 \
 -mthumb \
 -mfpu=fpv5-sp-d16 \
 -mfloat-abi=hard \
 -T"autogen/linkerfile.ld" \
 --specs=nano.specs \
 -Xlinker -Map=$(OUTPUT_DIR)/$(PROJECTNAME).map \
 -Wl,--gc-sections \
 -Wl,--no-warn-rwx-segments


####################################################################
# Pre/Post Build Rules                                             #
####################################################################
pre-build:
	# No pre-build defined

post-build: $(OUTPUT_DIR)/$(PROJECTNAME).out
	# No post-build defined

####################################################################
# SDK Build Rules                                                  #
####################################################################
$(OUTPUT_DIR)/sdk/app/common/util/app_log/app_log.o: $(SDK_PATH)/app/common/util/app_log/app_log.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/app/common/util/app_log/app_log.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/app/common/util/app_log/app_log.c
CDEPS += $(OUTPUT_DIR)/sdk/app/common/util/app_log/app_log.d
OBJS += $(OUTPUT_DIR)/sdk/app/common/util/app_log/app_log.o

$(OUTPUT_DIR)/sdk/app/common/util/app_timer/app_timer.o: $(SDK_PATH)/app/common/util/app_timer/app_timer.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/app/common/util/app_timer/app_timer.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/app/common/util/app_timer/app_timer.c
CDEPS += $(OUTPUT_DIR)/sdk/app/common/util/app_timer/app_timer.d
OBJS += $(OUTPUT_DIR)/sdk/app/common/util/app_timer/app_timer.o

$(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_control_stub.o: $(SDK_PATH)/hardware/board/src/sl_board_control_stub.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/hardware/board/src/sl_board_control_stub.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/hardware/board/src/sl_board_control_stub.c
CDEPS += $(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_control_stub.d
OBJS += $(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_control_stub.o

$(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_init.o: $(SDK_PATH)/hardware/board/src/sl_board_init.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/hardware/board/src/sl_board_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/hardware/board/src/sl_board_init.c
CDEPS += $(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_init.d
OBJS += $(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_init.o

$(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/memlcd_usart/sl_memlcd_spi.o: $(SDK_PATH)/hardware/driver/memlcd/src/memlcd_usart/sl_memlcd_spi.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/hardware/driver/memlcd/src/memlcd_usart/sl_memlcd_spi.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/hardware/driver/memlcd/src/memlcd_usart/sl_memlcd_spi.c
CDEPS += $(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/memlcd_usart/sl_memlcd_spi.d
OBJS += $(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/memlcd_usart/sl_memlcd_spi.o

$(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/sl_memlcd.o: $(SDK_PATH)/hardware/driver/memlcd/src/sl_memlcd.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/hardware/driver/memlcd/src/sl_memlcd.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/hardware/driver/memlcd/src/sl_memlcd.c
CDEPS += $(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/sl_memlcd.d
OBJS += $(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/sl_memlcd.o

$(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/sl_memlcd_display.o: $(SDK_PATH)/hardware/driver/memlcd/src/sl_memlcd_display.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/hardware/driver/memlcd/src/sl_memlcd_display.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/hardware/driver/memlcd/src/sl_memlcd_display.c
CDEPS += $(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/sl_memlcd_display.d
OBJS += $(OUTPUT_DIR)/sdk/hardware/driver/memlcd/src/sl_memlcd_display.o

$(OUTPUT_DIR)/sdk/platform/common/src/sl_assert.o: $(SDK_PATH)/platform/common/src/sl_assert.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/common/src/sl_assert.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/common/src/sl_assert.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_assert.d
OBJS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_assert.o

$(OUTPUT_DIR)/sdk/platform/common/src/sl_slist.o: $(SDK_PATH)/platform/common/src/sl_slist.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/common/src/sl_slist.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/common/src/sl_slist.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_slist.d
OBJS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_slist.o

$(OUTPUT_DIR)/sdk/platform/common/src/sl_string.o: $(SDK_PATH)/platform/common/src/sl_string.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/common/src/sl_string.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/common/src/sl_string.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_string.d
OBJS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_string.o

$(OUTPUT_DIR)/sdk/platform/common/src/sl_syscalls.o: $(SDK_PATH)/platform/common/src/sl_syscalls.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/common/src/sl_syscalls.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/common/src/sl_syscalls.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_syscalls.d
OBJS += $(OUTPUT_DIR)/sdk/platform/common/src/sl_syscalls.o

$(OUTPUT_DIR)/sdk/platform/common/toolchain/src/sl_memory.o: $(SDK_PATH)/platform/common/toolchain/src/sl_memory.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/common/toolchain/src/sl_memory.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/common/toolchain/src/sl_memory.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/common/toolchain/src/sl_memory.d
OBJS += $(OUTPUT_DIR)/sdk/platform/common/toolchain/src/sl_memory.o

$(OUTPUT_DIR)/sdk/platform/Device/SiliconLabs/EFR32MG21/Source/startup_efr32mg21.o: $(SDK_PATH)/platform/Device/SiliconLabs/EFR32MG21/Source/startup_efr32mg21.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/Device/SiliconLabs/EFR32MG21/Source/startup_efr32mg21.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/Device/SiliconLabs/EFR32MG21/Source/startup_efr32mg21.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/Device/SiliconLabs/EFR32MG21/Source/startup_efr32mg21.d
OBJS += $(OUTPUT_DIR)/sdk/platform/Device/SiliconLabs/EFR32MG21/Source/startup_efr32mg21.o

$(OUTPUT_DIR)/sdk/platform/Device/SiliconLabs/EFR32MG21/Source/system_efr32mg21.o: $(SDK_PATH)/platform/Device/SiliconLabs/EFR32MG21/Source/system_efr32mg21.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/Device/SiliconLabs/EFR32MG21/Source/system_efr32mg21.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/Device/SiliconLabs/EFR32MG21/Source/system_efr32mg21.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/Device/SiliconLabs/EFR32MG21/Source/system_efr32mg21.d
OBJS += $(OUTPUT_DIR)/sdk/platform/Device/SiliconLabs/EFR32MG21/Source/system_efr32mg21.o

$(OUTPUT_DIR)/sdk/platform/emdrv/dmadrv/src/dmadrv.o: $(SDK_PATH)/platform/emdrv/dmadrv/src/dmadrv.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emdrv/dmadrv/src/dmadrv.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emdrv/dmadrv/src/dmadrv.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emdrv/dmadrv/src/dmadrv.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emdrv/dmadrv/src/dmadrv.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_burtc.o: $(SDK_PATH)/platform/emlib/src/em_burtc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_burtc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_burtc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_burtc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_burtc.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_cmu.o: $(SDK_PATH)/platform/emlib/src/em_cmu.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_cmu.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_cmu.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_cmu.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_cmu.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_core.o: $(SDK_PATH)/platform/emlib/src/em_core.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_core.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_core.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_core.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_core.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_emu.o: $(SDK_PATH)/platform/emlib/src/em_emu.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_emu.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_emu.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_emu.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_emu.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_gpio.o: $(SDK_PATH)/platform/emlib/src/em_gpio.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_gpio.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_gpio.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_gpio.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_gpio.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_ldma.o: $(SDK_PATH)/platform/emlib/src/em_ldma.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_ldma.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_ldma.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_ldma.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_ldma.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_msc.o: $(SDK_PATH)/platform/emlib/src/em_msc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_msc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_msc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_msc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_msc.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_rtcc.o: $(SDK_PATH)/platform/emlib/src/em_rtcc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_rtcc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_rtcc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_rtcc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_rtcc.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_system.o: $(SDK_PATH)/platform/emlib/src/em_system.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_system.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_system.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_system.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_system.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_timer.o: $(SDK_PATH)/platform/emlib/src/em_timer.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_timer.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_timer.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_timer.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_timer.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_usart.o: $(SDK_PATH)/platform/emlib/src/em_usart.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_usart.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_usart.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_usart.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_usart.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/dmd/display/dmd_memlcd.o: $(SDK_PATH)/platform/middleware/glib/dmd/display/dmd_memlcd.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/dmd/display/dmd_memlcd.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/dmd/display/dmd_memlcd.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/dmd/display/dmd_memlcd.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/dmd/display/dmd_memlcd.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_narrow_6x8.o: $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_narrow_6x8.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_narrow_6x8.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_narrow_6x8.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_narrow_6x8.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_narrow_6x8.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_normal_8x8.o: $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_normal_8x8.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_normal_8x8.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_normal_8x8.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_normal_8x8.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_normal_8x8.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_number_16x20.o: $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_number_16x20.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_number_16x20.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/fonts/glib_font_number_16x20.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_number_16x20.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/fonts/glib_font_number_16x20.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/bmp.o: $(SDK_PATH)/platform/middleware/glib/glib/bmp.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/bmp.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/bmp.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/bmp.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/bmp.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib.o: $(SDK_PATH)/platform/middleware/glib/glib/glib.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/glib.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/glib.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_bitmap.o: $(SDK_PATH)/platform/middleware/glib/glib/glib_bitmap.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/glib_bitmap.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/glib_bitmap.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_bitmap.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_bitmap.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_circle.o: $(SDK_PATH)/platform/middleware/glib/glib/glib_circle.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/glib_circle.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/glib_circle.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_circle.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_circle.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_line.o: $(SDK_PATH)/platform/middleware/glib/glib/glib_line.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/glib_line.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/glib_line.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_line.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_line.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_polygon.o: $(SDK_PATH)/platform/middleware/glib/glib/glib_polygon.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/glib_polygon.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/glib_polygon.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_polygon.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_polygon.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_rectangle.o: $(SDK_PATH)/platform/middleware/glib/glib/glib_rectangle.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/glib_rectangle.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/glib_rectangle.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_rectangle.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_rectangle.o

$(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_string.o: $(SDK_PATH)/platform/middleware/glib/glib/glib_string.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/middleware/glib/glib/glib_string.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/middleware/glib/glib/glib_string.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_string.d
OBJS += $(OUTPUT_DIR)/sdk/platform/middleware/glib/glib/glib_string.o

$(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream.o: $(SDK_PATH)/platform/service/iostream/src/sl_iostream.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/iostream/src/sl_iostream.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/iostream/src/sl_iostream.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream.o

$(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_retarget_stdio.o: $(SDK_PATH)/platform/service/iostream/src/sl_iostream_retarget_stdio.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/iostream/src/sl_iostream_retarget_stdio.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/iostream/src/sl_iostream_retarget_stdio.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_retarget_stdio.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_retarget_stdio.o

$(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_stdlib_config.o: $(SDK_PATH)/platform/service/iostream/src/sl_iostream_stdlib_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/iostream/src/sl_iostream_stdlib_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/iostream/src/sl_iostream_stdlib_config.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_stdlib_config.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_stdlib_config.o

$(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_uart.o: $(SDK_PATH)/platform/service/iostream/src/sl_iostream_uart.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/iostream/src/sl_iostream_uart.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/iostream/src/sl_iostream_uart.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_uart.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_uart.o

$(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_usart.o: $(SDK_PATH)/platform/service/iostream/src/sl_iostream_usart.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/iostream/src/sl_iostream_usart.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/iostream/src/sl_iostream_usart.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_usart.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_usart.o

$(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager.o: $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager.o

$(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager_debug.o: $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager_debug.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager_debug.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager_debug.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager_debug.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager_debug.o

$(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager_hal_s2.o: $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager_hal_s2.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager_hal_s2.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/power_manager/src/sl_power_manager_hal_s2.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager_hal_s2.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/power_manager/src/sl_power_manager_hal_s2.o

$(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer.o: $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer.o

$(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_burtc.o: $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_burtc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_burtc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_burtc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_burtc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_burtc.o

$(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_prortc.o: $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_prortc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_prortc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_prortc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_prortc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_prortc.o

$(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_rtcc.o: $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_rtcc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_rtcc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_rtcc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_rtcc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_rtcc.o

$(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.o: $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.o

$(OUTPUT_DIR)/sdk/platform/service/udelay/src/sl_udelay.o: $(SDK_PATH)/platform/service/udelay/src/sl_udelay.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/udelay/src/sl_udelay.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/udelay/src/sl_udelay.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/udelay/src/sl_udelay.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/udelay/src/sl_udelay.o

$(OUTPUT_DIR)/sdk/platform/service/udelay/src/sl_udelay_armv6m_gcc.o: $(SDK_PATH)/platform/service/udelay/src/sl_udelay_armv6m_gcc.S
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/udelay/src/sl_udelay_armv6m_gcc.S'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(ASMFLAGS) -c -o $@ $(SDK_PATH)/platform/service/udelay/src/sl_udelay_armv6m_gcc.S
ASMDEPS_S += $(OUTPUT_DIR)/sdk/platform/service/udelay/src/sl_udelay_armv6m_gcc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/udelay/src/sl_udelay_armv6m_gcc.o

$(OUTPUT_DIR)/project/autogen/sl_board_default_init.o: autogen/sl_board_default_init.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_board_default_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_board_default_init.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_board_default_init.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_board_default_init.o

$(OUTPUT_DIR)/project/autogen/sl_iostream_handles.o: autogen/sl_iostream_handles.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_iostream_handles.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_iostream_handles.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_iostream_handles.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_iostream_handles.o

$(OUTPUT_DIR)/project/autogen/sl_iostream_init_usart_instances.o: autogen/sl_iostream_init_usart_instances.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_iostream_init_usart_instances.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_iostream_init_usart_instances.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_iostream_init_usart_instances.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_iostream_init_usart_instances.o

$(OUTPUT_DIR)/project/autogen/sl_power_manager_handler.o: autogen/sl_power_manager_handler.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_power_manager_handler.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_power_manager_handler.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_power_manager_handler.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_power_manager_handler.o

# Automatically-generated Simplicity Studio Metadata
# Please do not edit or delete these lines!
# SIMPLICITY_STUDIO_METADATA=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=END_SIMPLICITY_STUDIO_METADATA
# END OF METADATA