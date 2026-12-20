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
 '-DSL_BOARD_NAME="BRD4180B"' \
 '-DSL_BOARD_REV="A03"' \
 '-DHARDWARE_BOARD_DEFAULT_RF_BAND_2400=1' \
 '-DHARDWARE_BOARD_SUPPORTS_1_RF_BAND=1' \
 '-DHARDWARE_BOARD_SUPPORTS_RF_BAND_2400=1' \
 '-DHFXO_FREQ=38400000' \
 '-DSL_COMPONENT_CATALOG_PRESENT=1' \
 '-DMBEDTLS_CONFIG_FILE=<sl_mbedtls_config.h>' \
 '-DMBEDTLS_PSA_CRYPTO_CONFIG_FILE=<psa_crypto_config.h>' \
 '-DSL_RAIL_LIB_MULTIPROTOCOL_SUPPORT=0' \
 '-DSL_RAIL_UTIL_PA_CONFIG_HEADER=<sl_rail_util_pa_config.h>' \
 '-DSLI_RADIOAES_REQUIRES_MASKING=1'

ASM_DEFS += \
 '-DEFR32MG21A020F1024IM32=1' \
 '-DSL_BOARD_NAME="BRD4180B"' \
 '-DSL_BOARD_REV="A03"' \
 '-DHARDWARE_BOARD_DEFAULT_RF_BAND_2400=1' \
 '-DHARDWARE_BOARD_SUPPORTS_1_RF_BAND=1' \
 '-DHARDWARE_BOARD_SUPPORTS_RF_BAND_2400=1' \
 '-DHFXO_FREQ=38400000' \
 '-DSL_COMPONENT_CATALOG_PRESENT=1' \
 '-DMBEDTLS_CONFIG_FILE=<sl_mbedtls_config.h>' \
 '-DMBEDTLS_PSA_CRYPTO_CONFIG_FILE=<psa_crypto_config.h>' \
 '-DSL_RAIL_LIB_MULTIPROTOCOL_SUPPORT=0' \
 '-DSL_RAIL_UTIL_PA_CONFIG_HEADER=<sl_rail_util_pa_config.h>' \
 '-DSLI_RADIOAES_REQUIRES_MASKING=1'

INCLUDES += \
 -Iautogen \
 -Iconfig \
 -Iconfig/btconf \
 -I. \
 -I../common \
 -I$(SDK_PATH)/platform/Device/SiliconLabs/EFR32MG21/Include \
 -I$(SDK_PATH)/app/common/util/app_assert \
 -I$(SDK_PATH)/app/common/util/app_log \
 -I$(SDK_PATH)/app/common/util/app_timer \
 -I$(SDK_PATH)/platform/common/inc \
 -I$(SDK_PATH)/protocol/bluetooth/bgcommon/inc \
 -I$(SDK_PATH)/protocol/bluetooth/inc \
 -I$(SDK_PATH)/protocol/bluetooth/bgstack/ll/inc \
 -I$(SDK_PATH)/hardware/board/inc \
 -I$(SDK_PATH)/platform/CMSIS/Core/Include \
 -I$(SDK_PATH)/hardware/driver/configuration_over_swo/inc \
 -I$(SDK_PATH)/platform/driver/debug/inc \
 -I$(SDK_PATH)/platform/service/device_init/inc \
 -I$(SDK_PATH)/platform/emdrv/dmadrv/inc \
 -I$(SDK_PATH)/platform/middleware/glib/dmd \
 -I$(SDK_PATH)/platform/middleware/glib \
 -I$(SDK_PATH)/platform/emdrv/common/inc \
 -I$(SDK_PATH)/platform/emlib/inc \
 -I$(SDK_PATH)/app/bluetooth/common/gatt_service_device_information \
 -I$(SDK_PATH)/platform/middleware/glib/glib \
 -I$(SDK_PATH)/platform/service/iostream/inc \
 -I$(SDK_PATH)/hardware/driver/memlcd/src/ls013b7dh03 \
 -I$(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/config \
 -I$(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/config/preset \
 -I$(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/inc \
 -I$(SDK_PATH)/util/third_party/mbedtls/include \
 -I$(SDK_PATH)/util/third_party/mbedtls/library \
 -I$(SDK_PATH)/hardware/driver/memlcd/inc \
 -I$(SDK_PATH)/hardware/driver/memlcd/inc/memlcd_usart \
 -I$(SDK_PATH)/platform/emdrv/nvm3/inc \
 -I$(SDK_PATH)/platform/service/power_manager/inc \
 -I$(SDK_PATH)/platform/security/sl_component/sl_psa_driver/inc \
 -I$(SDK_PATH)/platform/radio/rail_lib/common \
 -I$(SDK_PATH)/platform/radio/rail_lib/protocol/ble \
 -I$(SDK_PATH)/platform/radio/rail_lib/protocol/ieee802154 \
 -I$(SDK_PATH)/platform/radio/rail_lib/protocol/wmbus \
 -I$(SDK_PATH)/platform/radio/rail_lib/protocol/zwave \
 -I$(SDK_PATH)/platform/radio/rail_lib/chip/efr32/efr32xg2x \
 -I$(SDK_PATH)/platform/radio/rail_lib/protocol/sidewalk \
 -I$(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions \
 -I$(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions/efr32xg21 \
 -I$(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_power_manager_init \
 -I$(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_rf_path \
 -I$(SDK_PATH)/platform/security/sl_component/se_manager/inc \
 -I$(SDK_PATH)/platform/security/sl_component/se_manager/src \
 -I$(SDK_PATH)/util/silicon_labs/silabs_core/memory_manager \
 -I$(SDK_PATH)/platform/common/toolchain/inc \
 -I$(SDK_PATH)/platform/service/system/inc \
 -I$(SDK_PATH)/platform/service/sleeptimer/inc \
 -I$(SDK_PATH)/platform/security/sl_component/sl_protocol_crypto/src \
 -I$(SDK_PATH)/platform/service/udelay/inc

GROUP_START =-Wl,--start-group
GROUP_END =-Wl,--end-group

PROJECT_LIBS = \
 -lgcc \
 -lc \
 -lm \
 -lnosys \
 $(SDK_PATH)/protocol/bluetooth/bgcommon/lib/libbgcommon_efr32xg21_gcc_release.a \
 $(SDK_PATH)/protocol/bluetooth/bgstack/ll/lib/libbluetooth_controller_efr32xg21_gcc_release.a \
 $(SDK_PATH)/protocol/bluetooth/lib/libbluetooth_host_efr32xg21_gcc_release.a \
 $(SDK_PATH)/platform/emdrv/nvm3/lib/libnvm3_CM33_gcc.a \
 $(SDK_PATH)/platform/radio/rail_lib/autogen/librail_release/librail_efr32xg21_gcc_release.a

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

$(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_control_gpio.o: $(SDK_PATH)/hardware/board/src/sl_board_control_gpio.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/hardware/board/src/sl_board_control_gpio.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/hardware/board/src/sl_board_control_gpio.c
CDEPS += $(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_control_gpio.d
OBJS += $(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_control_gpio.o

$(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_init.o: $(SDK_PATH)/hardware/board/src/sl_board_init.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/hardware/board/src/sl_board_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/hardware/board/src/sl_board_init.c
CDEPS += $(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_init.d
OBJS += $(OUTPUT_DIR)/sdk/hardware/board/src/sl_board_init.o

$(OUTPUT_DIR)/sdk/hardware/driver/configuration_over_swo/src/sl_cos.o: $(SDK_PATH)/hardware/driver/configuration_over_swo/src/sl_cos.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/hardware/driver/configuration_over_swo/src/sl_cos.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/hardware/driver/configuration_over_swo/src/sl_cos.c
CDEPS += $(OUTPUT_DIR)/sdk/hardware/driver/configuration_over_swo/src/sl_cos.d
OBJS += $(OUTPUT_DIR)/sdk/hardware/driver/configuration_over_swo/src/sl_cos.o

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

$(OUTPUT_DIR)/sdk/platform/driver/debug/src/sl_debug_swo.o: $(SDK_PATH)/platform/driver/debug/src/sl_debug_swo.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/driver/debug/src/sl_debug_swo.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/driver/debug/src/sl_debug_swo.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/driver/debug/src/sl_debug_swo.d
OBJS += $(OUTPUT_DIR)/sdk/platform/driver/debug/src/sl_debug_swo.o

$(OUTPUT_DIR)/sdk/platform/emdrv/dmadrv/src/dmadrv.o: $(SDK_PATH)/platform/emdrv/dmadrv/src/dmadrv.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emdrv/dmadrv/src/dmadrv.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emdrv/dmadrv/src/dmadrv.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emdrv/dmadrv/src/dmadrv.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emdrv/dmadrv/src/dmadrv.o

$(OUTPUT_DIR)/sdk/platform/emdrv/nvm3/src/nvm3_default_common_linker.o: $(SDK_PATH)/platform/emdrv/nvm3/src/nvm3_default_common_linker.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emdrv/nvm3/src/nvm3_default_common_linker.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emdrv/nvm3/src/nvm3_default_common_linker.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emdrv/nvm3/src/nvm3_default_common_linker.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emdrv/nvm3/src/nvm3_default_common_linker.o

$(OUTPUT_DIR)/sdk/platform/emdrv/nvm3/src/nvm3_hal_flash.o: $(SDK_PATH)/platform/emdrv/nvm3/src/nvm3_hal_flash.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emdrv/nvm3/src/nvm3_hal_flash.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emdrv/nvm3/src/nvm3_hal_flash.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emdrv/nvm3/src/nvm3_hal_flash.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emdrv/nvm3/src/nvm3_hal_flash.o

$(OUTPUT_DIR)/sdk/platform/emdrv/nvm3/src/nvm3_lock.o: $(SDK_PATH)/platform/emdrv/nvm3/src/nvm3_lock.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emdrv/nvm3/src/nvm3_lock.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emdrv/nvm3/src/nvm3_lock.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emdrv/nvm3/src/nvm3_lock.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emdrv/nvm3/src/nvm3_lock.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_acmp.o: $(SDK_PATH)/platform/emlib/src/em_acmp.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_acmp.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_acmp.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_acmp.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_acmp.o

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

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_dbg.o: $(SDK_PATH)/platform/emlib/src/em_dbg.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_dbg.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_dbg.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_dbg.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_dbg.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_emu.o: $(SDK_PATH)/platform/emlib/src/em_emu.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_emu.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_emu.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_emu.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_emu.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_gpcrc.o: $(SDK_PATH)/platform/emlib/src/em_gpcrc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_gpcrc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_gpcrc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_gpcrc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_gpcrc.o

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

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_iadc.o: $(SDK_PATH)/platform/emlib/src/em_iadc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_iadc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_iadc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_iadc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_iadc.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_ldma.o: $(SDK_PATH)/platform/emlib/src/em_ldma.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_ldma.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_ldma.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_ldma.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_ldma.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_letimer.o: $(SDK_PATH)/platform/emlib/src/em_letimer.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_letimer.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_letimer.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_letimer.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_letimer.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_msc.o: $(SDK_PATH)/platform/emlib/src/em_msc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_msc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_msc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_msc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_msc.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_prs.o: $(SDK_PATH)/platform/emlib/src/em_prs.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_prs.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_prs.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_prs.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_prs.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_rmu.o: $(SDK_PATH)/platform/emlib/src/em_rmu.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_rmu.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_rmu.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_rmu.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_rmu.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_rtcc.o: $(SDK_PATH)/platform/emlib/src/em_rtcc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_rtcc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_rtcc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_rtcc.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_rtcc.o

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_se.o: $(SDK_PATH)/platform/emlib/src/em_se.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_se.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_se.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_se.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_se.o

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

$(OUTPUT_DIR)/sdk/platform/emlib/src/em_wdog.o: $(SDK_PATH)/platform/emlib/src/em_wdog.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/emlib/src/em_wdog.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/emlib/src/em_wdog.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_wdog.d
OBJS += $(OUTPUT_DIR)/sdk/platform/emlib/src/em_wdog.o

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

$(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/pa-conversions/pa_conversions_efr32.o: $(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions/pa_conversions_efr32.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions/pa_conversions_efr32.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions/pa_conversions_efr32.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/pa-conversions/pa_conversions_efr32.d
OBJS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/pa-conversions/pa_conversions_efr32.o

$(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/pa-conversions/pa_curves_efr32.o: $(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions/pa_curves_efr32.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions/pa_curves_efr32.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/radio/rail_lib/plugin/pa-conversions/pa_curves_efr32.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/pa-conversions/pa_curves_efr32.d
OBJS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/pa-conversions/pa_curves_efr32.o

$(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/rail_util_power_manager_init/sl_rail_util_power_manager_init.o: $(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_power_manager_init/sl_rail_util_power_manager_init.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_power_manager_init/sl_rail_util_power_manager_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_power_manager_init/sl_rail_util_power_manager_init.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/rail_util_power_manager_init/sl_rail_util_power_manager_init.d
OBJS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/rail_util_power_manager_init/sl_rail_util_power_manager_init.o

$(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/rail_util_rf_path/sl_rail_util_rf_path.o: $(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_rf_path/sl_rail_util_rf_path.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_rf_path/sl_rail_util_rf_path.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/radio/rail_lib/plugin/rail_util_rf_path/sl_rail_util_rf_path.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/rail_util_rf_path/sl_rail_util_rf_path.d
OBJS += $(OUTPUT_DIR)/sdk/platform/radio/rail_lib/plugin/rail_util_rf_path/sl_rail_util_rf_path.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager.o: $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_attestation.o: $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_attestation.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_attestation.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_attestation.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_attestation.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_attestation.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_cipher.o: $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_cipher.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_cipher.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_cipher.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_cipher.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_cipher.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_entropy.o: $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_entropy.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_entropy.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_entropy.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_entropy.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_entropy.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_hash.o: $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_hash.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_hash.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_hash.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_hash.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_hash.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_key_derivation.o: $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_key_derivation.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_key_derivation.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_key_derivation.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_key_derivation.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_key_derivation.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_key_handling.o: $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_key_handling.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_key_handling.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_key_handling.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_key_handling.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_key_handling.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_signature.o: $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_signature.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_signature.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_signature.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_signature.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_signature.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_util.o: $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_util.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_util.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/se_manager/src/sl_se_manager_util.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_util.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/se_manager/src/sl_se_manager_util.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/sl_mbedtls.o: $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/sl_mbedtls.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/sl_mbedtls.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/sl_mbedtls.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/sl_mbedtls.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/sl_mbedtls.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/sl_psa_crypto.o: $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/sl_psa_crypto.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/sl_psa_crypto.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/sl_psa_crypto.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/sl_psa_crypto.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/sl_psa_crypto.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/sli_psa_crypto.o: $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/sli_psa_crypto.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/sli_psa_crypto.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_mbedtls_support/src/sli_psa_crypto.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/sli_psa_crypto.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_mbedtls_support/src/sli_psa_crypto.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_protocol_crypto/src/sli_protocol_crypto_radioaes.o: $(SDK_PATH)/platform/security/sl_component/sl_protocol_crypto/src/sli_protocol_crypto_radioaes.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_protocol_crypto/src/sli_protocol_crypto_radioaes.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_protocol_crypto/src/sli_protocol_crypto_radioaes.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_protocol_crypto/src/sli_protocol_crypto_radioaes.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_protocol_crypto/src/sli_protocol_crypto_radioaes.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_protocol_crypto/src/sli_radioaes_management.o: $(SDK_PATH)/platform/security/sl_component/sl_protocol_crypto/src/sli_radioaes_management.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_protocol_crypto/src/sli_radioaes_management.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_protocol_crypto/src/sli_radioaes_management.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_protocol_crypto/src/sli_radioaes_management.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_protocol_crypto/src/sli_radioaes_management.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sl_psa_its_nvm3.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sl_psa_its_nvm3.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sl_psa_its_nvm3.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sl_psa_its_nvm3.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sl_psa_its_nvm3.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sl_psa_its_nvm3.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_common.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_common.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_common.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_common.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_common.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_common.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_init.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_init.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_init.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_init.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_driver_init.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_trng.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_trng.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_trng.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_psa_trng.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_trng.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_psa_trng.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_aead.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_aead.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_aead.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_aead.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_aead.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_aead.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_builtin_keys.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_builtin_keys.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_builtin_keys.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_builtin_keys.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_builtin_keys.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_builtin_keys.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_cipher.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_cipher.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_cipher.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_cipher.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_cipher.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_cipher.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_key_derivation.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_key_derivation.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_key_derivation.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_key_derivation.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_key_derivation.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_key_derivation.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_key_management.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_key_management.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_key_management.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_key_management.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_key_management.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_key_management.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_mac.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_mac.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_mac.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_mac.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_mac.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_mac.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_signature.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_signature.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_signature.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_signature.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_signature.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_driver_signature.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_aead.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_aead.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_aead.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_aead.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_aead.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_aead.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_cipher.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_cipher.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_cipher.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_cipher.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_cipher.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_cipher.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_mac.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_mac.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_mac.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_mac.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_mac.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_driver_mac.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_key_derivation.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_key_derivation.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_key_derivation.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_key_derivation.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_key_derivation.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_opaque_key_derivation.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_aead.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_aead.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_aead.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_aead.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_aead.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_aead.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_cipher.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_cipher.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_cipher.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_cipher.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_cipher.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_cipher.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_hash.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_hash.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_hash.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_hash.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_hash.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_hash.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_mac.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_mac.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_mac.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_mac.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_mac.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_driver_mac.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_key_derivation.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_key_derivation.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_key_derivation.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_key_derivation.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_key_derivation.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_transparent_key_derivation.o

$(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_version_dependencies.o: $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_version_dependencies.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_version_dependencies.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/security/sl_component/sl_psa_driver/src/sli_se_version_dependencies.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_version_dependencies.d
OBJS += $(OUTPUT_DIR)/sdk/platform/security/sl_component/sl_psa_driver/src/sli_se_version_dependencies.o

$(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_emu_s2.o: $(SDK_PATH)/platform/service/device_init/src/sl_device_init_emu_s2.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/device_init/src/sl_device_init_emu_s2.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/device_init/src/sl_device_init_emu_s2.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_emu_s2.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_emu_s2.o

$(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_hfrco.o: $(SDK_PATH)/platform/service/device_init/src/sl_device_init_hfrco.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/device_init/src/sl_device_init_hfrco.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/device_init/src/sl_device_init_hfrco.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_hfrco.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_hfrco.o

$(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_hfxo_s2.o: $(SDK_PATH)/platform/service/device_init/src/sl_device_init_hfxo_s2.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/device_init/src/sl_device_init_hfxo_s2.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/device_init/src/sl_device_init_hfxo_s2.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_hfxo_s2.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_hfxo_s2.o

$(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_lfxo_s2.o: $(SDK_PATH)/platform/service/device_init/src/sl_device_init_lfxo_s2.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/device_init/src/sl_device_init_lfxo_s2.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/device_init/src/sl_device_init_lfxo_s2.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_lfxo_s2.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_lfxo_s2.o

$(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_nvic.o: $(SDK_PATH)/platform/service/device_init/src/sl_device_init_nvic.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/device_init/src/sl_device_init_nvic.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/device_init/src/sl_device_init_nvic.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_nvic.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/device_init/src/sl_device_init_nvic.o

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

$(OUTPUT_DIR)/sdk/platform/service/system/src/sl_system_init.o: $(SDK_PATH)/platform/service/system/src/sl_system_init.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/system/src/sl_system_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/system/src/sl_system_init.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/system/src/sl_system_init.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/system/src/sl_system_init.o

$(OUTPUT_DIR)/sdk/platform/service/system/src/sl_system_process_action.o: $(SDK_PATH)/platform/service/system/src/sl_system_process_action.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/system/src/sl_system_process_action.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/system/src/sl_system_process_action.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/system/src/sl_system_process_action.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/system/src/sl_system_process_action.o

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

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sl_bt_stack_init.o: $(SDK_PATH)/protocol/bluetooth/src/sl_bt_stack_init.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sl_bt_stack_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sl_bt_stack_init.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sl_bt_stack_init.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sl_bt_stack_init.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_accept_list_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_accept_list_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_accept_list_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_accept_list_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_accept_list_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_accept_list_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_advertiser_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_advertiser_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_advertiser_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_advertiser_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_advertiser_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_advertiser_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_connection_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_connection_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_connection_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_connection_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_connection_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_connection_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_dynamic_gattdb_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_dynamic_gattdb_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_dynamic_gattdb_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_dynamic_gattdb_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_dynamic_gattdb_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_dynamic_gattdb_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_l2cap_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_l2cap_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_l2cap_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_l2cap_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_l2cap_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_l2cap_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_pawr_advertiser_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_pawr_advertiser_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_pawr_advertiser_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_pawr_advertiser_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_pawr_advertiser_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_pawr_advertiser_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_periodic_adv_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_periodic_adv_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_periodic_adv_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_periodic_adv_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_periodic_adv_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_periodic_adv_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_periodic_advertiser_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_periodic_advertiser_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_periodic_advertiser_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_periodic_advertiser_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_periodic_advertiser_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_periodic_advertiser_config.o

$(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_sync_config.o: $(SDK_PATH)/protocol/bluetooth/src/sli_bt_sync_config.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/protocol/bluetooth/src/sli_bt_sync_config.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/protocol/bluetooth/src/sli_bt_sync_config.c
CDEPS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_sync_config.d
OBJS += $(OUTPUT_DIR)/sdk/protocol/bluetooth/src/sli_bt_sync_config.o

$(OUTPUT_DIR)/sdk/util/silicon_labs/silabs_core/memory_manager/sl_malloc.o: $(SDK_PATH)/util/silicon_labs/silabs_core/memory_manager/sl_malloc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/silicon_labs/silabs_core/memory_manager/sl_malloc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/silicon_labs/silabs_core/memory_manager/sl_malloc.c
CDEPS += $(OUTPUT_DIR)/sdk/util/silicon_labs/silabs_core/memory_manager/sl_malloc.d
OBJS += $(OUTPUT_DIR)/sdk/util/silicon_labs/silabs_core/memory_manager/sl_malloc.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/cipher.o: $(SDK_PATH)/util/third_party/mbedtls/library/cipher.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/cipher.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/cipher.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/cipher.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/cipher.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/cipher_wrap.o: $(SDK_PATH)/util/third_party/mbedtls/library/cipher_wrap.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/cipher_wrap.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/cipher_wrap.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/cipher_wrap.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/cipher_wrap.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/constant_time.o: $(SDK_PATH)/util/third_party/mbedtls/library/constant_time.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/constant_time.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/constant_time.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/constant_time.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/constant_time.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/platform.o: $(SDK_PATH)/util/third_party/mbedtls/library/platform.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/platform.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/platform.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/platform.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/platform.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/platform_util.o: $(SDK_PATH)/util/third_party/mbedtls/library/platform_util.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/platform_util.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/platform_util.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/platform_util.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/platform_util.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_aead.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_aead.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_aead.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_aead.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_aead.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_aead.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_cipher.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_cipher.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_cipher.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_cipher.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_cipher.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_cipher.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_client.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_client.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_client.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_client.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_client.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_client.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_driver_wrappers_no_static.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_driver_wrappers_no_static.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_driver_wrappers_no_static.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_driver_wrappers_no_static.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_driver_wrappers_no_static.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_driver_wrappers_no_static.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_ecp.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_ecp.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_ecp.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_ecp.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_ecp.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_ecp.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_ffdh.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_ffdh.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_ffdh.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_ffdh.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_ffdh.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_ffdh.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_hash.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_hash.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_hash.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_hash.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_hash.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_hash.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_mac.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_mac.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_mac.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_mac.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_mac.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_mac.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_pake.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_pake.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_pake.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_pake.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_pake.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_pake.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_rsa.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_rsa.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_rsa.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_rsa.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_rsa.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_rsa.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_se.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_se.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_se.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_se.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_se.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_se.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_slot_management.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_slot_management.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_slot_management.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_slot_management.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_slot_management.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_slot_management.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_storage.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_storage.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_storage.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_crypto_storage.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_storage.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_crypto_storage.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_util.o: $(SDK_PATH)/util/third_party/mbedtls/library/psa_util.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/psa_util.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/psa_util.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_util.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/psa_util.o

$(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/threading.o: $(SDK_PATH)/util/third_party/mbedtls/library/threading.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/mbedtls/library/threading.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/mbedtls/library/threading.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/threading.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/mbedtls/library/threading.o

$(OUTPUT_DIR)/project/_/common/beacon_lcd.o: ../common/beacon_lcd.c
	@$(POSIX_TOOL_PATH)echo 'Building ../common/beacon_lcd.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ ../common/beacon_lcd.c
CDEPS += $(OUTPUT_DIR)/project/_/common/beacon_lcd.d
OBJS += $(OUTPUT_DIR)/project/_/common/beacon_lcd.o

$(OUTPUT_DIR)/project/_/common/beacon_protocol.o: ../common/beacon_protocol.c
	@$(POSIX_TOOL_PATH)echo 'Building ../common/beacon_protocol.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ ../common/beacon_protocol.c
CDEPS += $(OUTPUT_DIR)/project/_/common/beacon_protocol.d
OBJS += $(OUTPUT_DIR)/project/_/common/beacon_protocol.o

$(OUTPUT_DIR)/project/_/common/custom_adv.o: ../common/custom_adv.c
	@$(POSIX_TOOL_PATH)echo 'Building ../common/custom_adv.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ ../common/custom_adv.c
CDEPS += $(OUTPUT_DIR)/project/_/common/custom_adv.d
OBJS += $(OUTPUT_DIR)/project/_/common/custom_adv.o

$(OUTPUT_DIR)/project/app.o: app.c
	@$(POSIX_TOOL_PATH)echo 'Building app.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ app.c
CDEPS += $(OUTPUT_DIR)/project/app.d
OBJS += $(OUTPUT_DIR)/project/app.o

$(OUTPUT_DIR)/project/autogen/gatt_db.o: autogen/gatt_db.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/gatt_db.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/gatt_db.c
CDEPS += $(OUTPUT_DIR)/project/autogen/gatt_db.d
OBJS += $(OUTPUT_DIR)/project/autogen/gatt_db.o

$(OUTPUT_DIR)/project/autogen/sl_bluetooth.o: autogen/sl_bluetooth.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_bluetooth.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_bluetooth.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_bluetooth.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_bluetooth.o

$(OUTPUT_DIR)/project/autogen/sl_board_default_init.o: autogen/sl_board_default_init.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_board_default_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_board_default_init.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_board_default_init.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_board_default_init.o

$(OUTPUT_DIR)/project/autogen/sl_device_init_clocks.o: autogen/sl_device_init_clocks.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_device_init_clocks.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_device_init_clocks.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_device_init_clocks.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_device_init_clocks.o

$(OUTPUT_DIR)/project/autogen/sl_event_handler.o: autogen/sl_event_handler.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_event_handler.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_event_handler.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_event_handler.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_event_handler.o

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

$(OUTPUT_DIR)/project/dht11.o: dht11.c
	@$(POSIX_TOOL_PATH)echo 'Building dht11.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ dht11.c
CDEPS += $(OUTPUT_DIR)/project/dht11.d
OBJS += $(OUTPUT_DIR)/project/dht11.o

$(OUTPUT_DIR)/project/main.o: main.c
	@$(POSIX_TOOL_PATH)echo 'Building main.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ main.c
CDEPS += $(OUTPUT_DIR)/project/main.d
OBJS += $(OUTPUT_DIR)/project/main.o

$(OUTPUT_DIR)/project/sl_gatt_service_device_information.o: sl_gatt_service_device_information.c
	@$(POSIX_TOOL_PATH)echo 'Building sl_gatt_service_device_information.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ sl_gatt_service_device_information.c
CDEPS += $(OUTPUT_DIR)/project/sl_gatt_service_device_information.d
OBJS += $(OUTPUT_DIR)/project/sl_gatt_service_device_information.o

# Automatically-generated Simplicity Studio Metadata
# Please do not edit or delete these lines!
# SIMPLICITY_STUDIO_METADATA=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END_SIMPLICITY_STUDIO_METADATA
# END OF METADATA