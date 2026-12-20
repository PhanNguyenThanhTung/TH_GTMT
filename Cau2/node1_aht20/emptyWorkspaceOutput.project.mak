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
 -I$(SDK_PATH)/platform/driver/i2cspm/inc \
 -I$(SDK_PATH)/platform/service/iostream/inc \
 -I$(SDK_PATH)/hardware/driver/memlcd/src/ls013b7dh03 \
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

$(OUTPUT_DIR)/sdk/platform/driver/i2cspm/src/sl_i2cspm.o: $(SDK_PATH)/platform/driver/i2cspm/src/sl_i2cspm.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/driver/i2cspm/src/sl_i2cspm.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/driver/i2cspm/src/sl_i2cspm.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/driver/i2cspm/src/sl_i2cspm.d
OBJS += $(OUTPUT_DIR)/sdk/platform/driver/i2cspm/src/sl_i2cspm.o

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

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_i2c.o: $(SDK_PATH)/platform/emlib/src/em_i2c.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_i2c.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_i2c.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_i2c.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_i2c.o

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

$(OUTPUT_DIR)/project/autogen/sl_i2cspm_init.o: autogen/sl_i2cspm_init.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_i2cspm_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_i2cspm_init.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_i2cspm_init.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_i2cspm_init.o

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