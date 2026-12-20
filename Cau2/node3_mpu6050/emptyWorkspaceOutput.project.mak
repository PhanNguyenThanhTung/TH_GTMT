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
# SIMPLICITY_STUDIO_METADATA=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END_SIMPLICITY_STUDIO_METADATA
# END OF METADATA