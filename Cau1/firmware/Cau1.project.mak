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
 '-DRTT_USE_ASM=0' \
 '-DSEGGER_RTT_SECTION="SEGGER_RTT"' \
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
 '-DRTT_USE_ASM=0' \
 '-DSEGGER_RTT_SECTION="SEGGER_RTT"' \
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
 -I$(SDK_PATH)/platform/driver/i2cspm/inc \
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
 -I$(SDK_PATH)/util/third_party/segger/systemview/SEGGER \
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

$(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_rtt.o: $(SDK_PATH)/platform/service/iostream/src/sl_iostream_rtt.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/platform/service/iostream/src/sl_iostream_rtt.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/platform/service/iostream/src/sl_iostream_rtt.c
CDEPS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_rtt.d
OBJS += $(OUTPUT_DIR)/sdk/platform/service/iostream/src/sl_iostream_rtt.o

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

$(OUTPUT_DIR)/sdk/util/third_party/segger/systemview/SEGGER/SEGGER_RTT.o: $(SDK_PATH)/util/third_party/segger/systemview/SEGGER/SEGGER_RTT.c
	@$(POSIX_TOOL_PATH)echo 'Building $(SDK_PATH)/util/third_party/segger/systemview/SEGGER/SEGGER_RTT.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(SDK_PATH)/util/third_party/segger/systemview/SEGGER/SEGGER_RTT.c
CDEPS += $(OUTPUT_DIR)/sdk/util/third_party/segger/systemview/SEGGER/SEGGER_RTT.d
OBJS += $(OUTPUT_DIR)/sdk/util/third_party/segger/systemview/SEGGER/SEGGER_RTT.o

$(OUTPUT_DIR)/project/_/common/protocol.o: ../common/protocol.c
	@$(POSIX_TOOL_PATH)echo 'Building ../common/protocol.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ ../common/protocol.c
CDEPS += $(OUTPUT_DIR)/project/_/common/protocol.d
OBJS += $(OUTPUT_DIR)/project/_/common/protocol.o

$(OUTPUT_DIR)/project/_/common/sensor_math.o: ../common/sensor_math.c
	@$(POSIX_TOOL_PATH)echo 'Building ../common/sensor_math.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ ../common/sensor_math.c
CDEPS += $(OUTPUT_DIR)/project/_/common/sensor_math.d
OBJS += $(OUTPUT_DIR)/project/_/common/sensor_math.o

$(OUTPUT_DIR)/project/aht20.o: aht20.c
	@$(POSIX_TOOL_PATH)echo 'Building aht20.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ aht20.c
CDEPS += $(OUTPUT_DIR)/project/aht20.d
OBJS += $(OUTPUT_DIR)/project/aht20.o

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

$(OUTPUT_DIR)/project/bme280.o: bme280.c
	@$(POSIX_TOOL_PATH)echo 'Building bme280.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ bme280.c
CDEPS += $(OUTPUT_DIR)/project/bme280.d
OBJS += $(OUTPUT_DIR)/project/bme280.o

$(OUTPUT_DIR)/project/custom_adv.o: custom_adv.c
	@$(POSIX_TOOL_PATH)echo 'Building custom_adv.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ custom_adv.c
CDEPS += $(OUTPUT_DIR)/project/custom_adv.d
OBJS += $(OUTPUT_DIR)/project/custom_adv.o

$(OUTPUT_DIR)/project/i2c.o: i2c.c
	@$(POSIX_TOOL_PATH)echo 'Building i2c.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ i2c.c
CDEPS += $(OUTPUT_DIR)/project/i2c.d
OBJS += $(OUTPUT_DIR)/project/i2c.o

$(OUTPUT_DIR)/project/main.o: main.c
	@$(POSIX_TOOL_PATH)echo 'Building main.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ main.c
CDEPS += $(OUTPUT_DIR)/project/main.d
OBJS += $(OUTPUT_DIR)/project/main.o

$(OUTPUT_DIR)/project/sensors.o: sensors.c
	@$(POSIX_TOOL_PATH)echo 'Building sensors.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ sensors.c
CDEPS += $(OUTPUT_DIR)/project/sensors.d
OBJS += $(OUTPUT_DIR)/project/sensors.o

$(OUTPUT_DIR)/project/sl_gatt_service_device_information.o: sl_gatt_service_device_information.c
	@$(POSIX_TOOL_PATH)echo 'Building sl_gatt_service_device_information.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ sl_gatt_service_device_information.c
CDEPS += $(OUTPUT_DIR)/project/sl_gatt_service_device_information.d
OBJS += $(OUTPUT_DIR)/project/sl_gatt_service_device_information.o

# Automatically-generated Simplicity Studio Metadata
# Please do not edit or delete these lines!
# SIMPLICITY_STUDIO_METADATA=eJztvQmT3DaaJvxXHBUTX+whFSurJFmttbvDLcm2tq2WVlWe2YlRBwNJIjPp4jUksw539H//ABC8QeJ6waze3d0eqzITeJ4HL+7rxd/PPn/59D/fv73xv3z6dHP25uzvX8++vP/lh5sP//re7//09ezN17OvZ/84e9bGuP7065e3769JpO/+9JDE39zhooyy9PuvZ5vzi69n3+A0yMIo3ZMvfr358fnrr2d/+uPX9Lu8yH7DQfUNiZKWb5IsxDEJcaiq/I3n3d/fn5dRjLbleZAlXll619UxjLJzHGQFJqAkdo6L6vE6IP+SeBzt6xmB/uab73ZZHOLimxQl9Ed0rLI9TvmPk5/PyzjwywpVuA1Bw0QxbkMEReAHWbqL9vRPwn8sIvI9DfPGO2QJ9lBRZUV0LL2fs8C/Qbn38182/l9R8sK7+dn/6ebjjfe5lui9RceNt4uK5B4VJF6tzetEeBM2r9Ht1cLbZPQk7lFV+eH23Im4Hri3RH5wSX6YIS9jfxsfcZVl1cFN8scMchlODDFmmJWRoSL0Q7xDx7jyozSq3JlFSCUU9uXmvf82S/IsxWlVurHQlGPORkETyg9QheJs7yzLhExzskJ8FwWYGdIP4iy4LZ1lnZhqThi+oyk4oDSMceHMVhMWNTmuTDRhmZMTXQZlnritaiMOqRTSl6QBdlTRZohmRWVlVWCUcFs6FCUgUhblLOcERFJRrF6ukIvzfGoSjyVR0Yvo3IhzrGZy17GrgHVGbuQnWxxWcckHgD7HdCV0iU9VYlWgtNxlRbK6WCHzXEHIs3tc+AlK0Z7867rvmGWbtWpeotUyXcy1KG17jOIqSleVOM8plBpH6S0u6DfncehC14hAPBciAvnsNMKlkwnRiKGWMZgcjma4tf3m5r/biv4+N/dl068a4Figiszsz5sIcEmr8b0a2FugVJkKk9qX4CQrHptJNGgZ5VJFJNJ5oWNBIh4lTSlBJVZeU96UUqgU5bmPypIUdZfihCyzesgczrWYIYV0aFOPL+7IVNNxFi4zKsxJXOsTMonb6TjaulQzwp+zDWlE4iDk9nTeXomo5pSVMcZ5FSVk+OJWl5BIbRTnVtgcl1Db9fuffnr/xf9yc+O/JSGdaBJwCLWkd8lVuyrn0EYzPEJNbMhZPOZV5lKRkEVltS3ePTgVtkwnVBgmKCzuXIqaMCwvKZNwVZHFrocJM1zykQwK7+iYuHTeMEgoVcobTo4rFrch27y+7XHvl/fuK8KUZ05TgaLYP1bRuDWu162dylSkVsntw7qty0GhdRkmEK1nS6SlrNiRGM5nTkt8avlbBOtm8JBPqJEM99gQtMC8xjnUt8A1O/IdrOU5G/ROWGR6uJ3XkTUhky/m7HFwm/lleOu/OH95vplb1cljVNGl0cG6ziDEO8bd+30S4jqKIyLtF7QtB8EmAd//+OXq8uNPl5tRsClidixGnII1p/KxrHDi411xdZnsLzeSVdrrKMmJ0Kh6rE+JeNfv/lJ6rZ28xhRenWKvlyyvVe7V0jwRtyeRWxEpx/xEekXkY8Gj5bKZzPmQBvExlOZOy4QuLi92m4vLF1FydSmpKTBp5gq9eQmSrGoj+ihI8tNobqnVtUp3qpxJHe5WSZVuj7vgRFIbag2tBUpOJpZz66itTmdazq2sNkiOJ9LKmZWV0h443WUnUttjV1ecIBKvDIooJ+pOJXwiQl1/HsenUs2plbXik5VjrFmOdyWZEpxIa8utrHafB8WpWrOWW0NtdCrTNtRaWv08K6oTCm75lVWzCe2JFLfcGmofTif2QU9rdHmqesaZ1ZWi8GRSObW61gAFB3wqtS25st6Y9NcnUttQa2l92KJTjWz69Nqa6W5YlJ5suiaSoZ4GzDZhTyW9Y1dXfMJeI9buNeLT9Rqxbq8R3+3DU2nl1Mpak/JU3QZnVlaaF6dqGDizjlK/jPYpik+ouK9AWXlRBacqDg21stYSJyiKt9nDiQQP+NVVn2xOXGrOicvHMtjJ9nCciW3JlfWesv/V732Pp+x+j/r9Lzv4diq5Dbey2vtQeinRldiGWqY14duX68rss8o25sZ7eWsKFZEr7csJvpx8Nf1ifOI/SbJ0aW83SoPJnu5wQxxVWRKB9aW1Io/QegNsb1EDTo9gWzRDBQ3yMv+e7rNzjwZudIwZlvXUp9Qd5UmLvayhjuVGQ4e9rKGsiigFax+HGjpsiYY4Kh1lRQstswKqjmAD9LEVGmxvqSGatCtlIW1X6nIGdEaCqya03gBbqfw40dBhSzSQASKKY9mdWVMVPXSVcuxGRAOtV4aqLIuDA4rS5VNH06I2dxMMOHWtviadHYsn68oVOuLZ+2wF3sP3Q11ieM2fkE1GLWIbryJLRc8+CPy8wFE9EHOta8omLQPaw7m3H68/XC+N5t4yt0hLxWzucNfAeEFSRiVzWRLJ/XwoW46p96jEdnA8JVrM1Do48DhsVtbsaGykqvqdXVPAD2CjAIGkIYmClfZw61+zFtqLF7qGauhh4CC5unKpps+xqCbJjz4qkrvXDtUMOOAbgbCISMlcagXY0Wv7PrO9nwHVbdbKPYbbdJkDEje9ZkcBlOeDdPDmf0Cin+nThLErrPaZWOMA52AN2mRhR+Em/zg+bObxJPDc6yjg6yuZicgO2PfudCznuFpxn3j0AjIdT4nXY+iKv4hUNkIb3U1bWefM0TrpBZ+VZc6eS5LdNFtdp3hzWXbddmWZc3vgSzLTO7gFUEWZDaV+k6rWtQ8vhZaXUD2EKHltVy8i1a9+6yptOXWr3/pG7bHqVsL1xcZmYlm9WFdpQwkxquOOUwDGdRwJ2hYNbju46/HI8ql1C1PgChV7XPllRTjXkiigVVdcgS19ymVWgpXpBW0kNT0nMmupnLAq6z0iuGV9qcyGTF1duaq8UqgPbGrU1E7gwUmbnmZ+1OPRqlMr6Wq4DOvUWionrHp1ai2ZDZlEXbSqPAGbZp1fzXziQz5GA4aByxH7UcMADroRHIA3LeGEUZZpQycrbFltfaEdr57cA4odjKQV9HbE0ko7jJgX0R2qwHbHliQvULvpHYdlz2kKeRswYTQp7asL7Xj1Cs8aSgWUAM1qfSjPvj3lh/sUPP5rG6OG7h3j6BPJihUPnhdZgMvSR8zJ6ioKp5Ru6nbfIMDFkKerOQA1JDKz/BoKp5QQFaV1yglQWVos8JLYIncnjvpc0kzrXI/SjpRd4FhR4oBUUyvJdeqUY221Ha2m3tqHyNpyW1ZNtauX1iGrtDseRgRvZsZCRYSOmveu/rpLVHvKts+lYXPn0sZkAA36McQxerRvzGsc6KpRozbVouOQVds6JDt18yphx5Ku3Qsb0bmpCNwGwCWNJ4dXgI4D/vQDTsLibvHsA3M+bFkgaxCo0sg0c6/ILMs7eAeZzMGBcnigneZvBw/QegjuE+knGAcZ3HHcOr29OwstOkByqWNzy8T2faPDppkisxSPKRYbSxrYoQ4lfn+PU1zAHakQ2aNHIdcDOHYSaRGOlGZ0+LsYlbKXQ23VdCRyTfQwl0s5Db6Dgy6jdwloE+HXbzfB9hQsQbSfWCbUyX+H+gYkivnvUE6Dr5//cbRdzn8SgFG8/Xh1xUZpCDwZhMIT0cAPpJIoDGNM/Ucvjab2U6NMxluhzDtzGJX5dJIwMS9B4o/JQJWPLo3s3Rwydgk9LsYbsil7Nh7qhWrIhEITgb8alXIsyLOR8m2SuzIx+w/HX2wMaECnIhoCqQp/G1UJcmuREY9cUxAVQYzda+p45JpI17OCooZFrifP4sc93D7EvKQekVxVgYMKpfs1Mm9AJVcGezt5XtbcTWVBK+So/WxbIdmQlDUSLkU0BAo1Povh3C4vVPiGRr9j2WVpNX6xQZQSGs5PUVFk9/6rh9euChyT480xyg1eRyLIZAD7ekWZA0ZVmcdkiwt/8+rh8mI1oSNOpQLTX5dJ/Ooxh3NaOdbbx19wRUCaAXZCzpWMPv6SjDyhVnWmooNfdIogX18djx71HHGQTGHvUIDN8Gji6OSuB7xgZRIKdEdwwD+z6zcWQJ8KcEHPcSXkWQE28Biyc+Bl+nALNr4YsHPcZXLsyPBYxfC1+3cX9C2yTADc1YgRv+jyw5ieuuV2wc5xJeTU0bYTdg68TM98Ubugb4Al9Bj0XMFQAZ45PTAWQZ3WuhDAcZfJqR9aF+Qcd5m8cNTsFCrNDuTZoiG78PzQmL5009mUCl1NfUzNDX0LvSzBXbVTrHSgl48GAuYuGo0EMJ+eLvgbYD0PXxLvk80YEmz7iQpmm8TJzOtr4sGpC/6Zx7Qm48ND5Cb9DbB8bOyEXeR7QUDOfEMhwJ3zoYYe/KJzvMh3ZYsh9rI9YL1+DmuDitNPVmrBlgdGtUG2LMCmNJAeR4dlQcXhKO1lUbI7pm5ahB72sghgB2gDEWouaJv5pZusKETndwT08OdIRjLmT5GI5tEuVHBc+TzaBbnQQY54Hu2CfuaBNuE82g2/6M010TzaBbvw2SzhPNoJu/AlLOE82gW9+LGouXm0EwVz7xCJ5tEuBAgflRGQuxwhDeHlU3oXGoRP1oim9E66ZJUWEPKpmSG78CEZwZTeBXmp0AkDPgEz5FYxO+yrLkP+mTdbZpY0HEng0CoSnI6EphQqqywulCg2yaDuHgYC5lw7iFZZXPCLnmQxcEgZEF3V4+KuIXuDIc9SnEpcUlKX3FscVnHpl8ecvvgqO15Yuz+RnS6kE+MGGAUBjnGBYO/S1lbw+kn1pqnxarnekp7xoYCFpGRJGuUFLjHc1rJNSkZyFBKSl+jJ5IdIi/LJUOlZ8kniGylwt94Uk9w8L9DRSzOK2SYoHvMK0P+antyhAsWidVLJYwlmZUl0J2i+LK1dfZpnFDp6Sc4gTBo8uMtLWkJ73BKVQZCcTGWPW6YyQcHpZPbIZbURc4crySn6KVZExwpkig9oczLL9snlOi9fvjql0h69XOvLzeUptfboJVr3J6z/e+X6j4PfcnSLT6Z0xK81ijhRRzVUoDeKOI3ksQQ1K9+h+Ah39tbEyp0CpXGP0hXNGlnwZIkosMoYvDZuVcDdi5g1Vad8MDxsuBWLYo0A7CJMT/FIgp5wvjN6WumdCAXxZOjAdzH9EOc4DXEaRNj9rE2QhAUpagnh6d8eo7iKUv8WP54qHTNKtJJBIvVHdSdNyFSLdlJI20U9WIK61jNNylCLVlIQRmA3eM0S0CjQkk1mM6dVzQVoiS6jfYqqI9yZfzPpAxlaCQii/ADpEs1EfadBTXpVoLTMUUGwn0QyFvUYJ+kA6DfCPkGHGQcTysk5Yau0oMY4OadrrebF6CfmSfR6y4LUEpXl6D+PT6ArEerQSsKTyJJZLSa5cdK2eU6KSUJO2ISJhaitRERV6TNfXqtLn9DDbsAMX1YokSDQyCJRWuEipS5Zi2NZ4dAvSeLJlMH5Mk3PNHSFhnz0lrRMM1ZQPp9SYmR6pAnCRQHnfUFHeUssqEzi0qm0vrJySmZF6C0O7TCbRbhftlyW35dhsUB0gkQsSNGfw59G/0iByWzypMI7DTYLQCdNwlSLzbLcyZOit/E7WZM5qX4uQGu4SG/90Iw7VQskkqGVAFC3MWbiZzzLzAnvzyFPbf5ZLfpJOWVGCHXA7SQ250FgthH9Ds/xNAePH+4aMsunZF14/1hF8enktvRamleZzS+p1pjD96MR3CLLAV840BbeU6ClfIWF4CXZyiu//UirrmItqTdYwhpHP6A0jAEdNxqmoi9DKw1r7VEtJUBvg6ofE1UVLqtTF6ORCrWevImclZBv+ShpF/Lrq/a3pP9PcHV6/UMlLg9y9/rztdLcPFw0YNaqJSHeRanzoeKC4r4CLeVrDHGXdKtPNCZDp9OJbuj1avRKq3tj4bMatCzeri6zk0qnM/1Eh14eNNFPmQd9DXpj/wMRAP7IunYWjGXopeHk6g11r7G0uqhbfV1VNOs5nfCeAv151+lkH2ae9NGZd51OvcES9uyE57Sp6MswnHedLgEDDcbzrtPpH6kAvchQZFUWZDG/2QF1m2GI6heIWAStcVp9SNydul8QpDB0aYKves57JikzWlS2uIeI7lfU1TJDcfgoSvepUjCjxbRiaju7YPxLni4KFMW+9NUs4cOXI9NTJCg7M9leo61537JhmFhvLMNPdmBuaealNCxyObV7SZ+dnfHpA51gM7IFdWJSuVjQFYYFffObZBNJ0DPxBVXzE26VfrJpBmS94zbGst6RqSHhHKW5UeoRCq/PZbhWiDF+fXG5eflCKV1dcNfJ65g8AbNZYu+T7XH6sJAonSyk6yQyEm/IZ5aw3+/RnVrBZCFdJ4yReEM+Q/82UYjvUXyrlLYmsOvkNTzehBVs3E69XMvaIrwrri7lB4ZZsIf95YP82DBLD6X2yxwH0Q7OMdu44SYcHhPmtfI8MbvycVVjW6Njle2xaJA0fraVKSxwjFEprW1N8CZ9G/rEahMZ6kXXkVl5SryRVE+qBazc5vFxH0lNmaPnQZbyA6TiBllYhDfyIkyG9CypdOfAz5FPhv13zsYfdWq9YXLaEr3x5sWYHsKmIB1VnaFQ81SlxM0JkEzv2sSfSPKIW0HtJJFrFqE5AYpWrofoJ9ItEqBZOk4heUGt2lClV9Oze3aittmFiqauJRdbrUl0t9VlidlTUCZfbl1EcJrZVmkDKArFjrT71UEr/3mctTKd03lzGnSyt4m2Up4uSne4Wjf+OBpP5v2hu3xBbhSCJmJ5UY8Q8EWi5YW9LpxlhhCgZq2FqvM6YG/IsbgiRHJpDUUTGv3VIBo/zqaufifWja1fpRIlhKB6PfRFozbh4M3ZV6GYte6EDAnMcpR54ZbnKcRja6JkMFxvwCDNWQiX5CpaFPK3pDTYsSIBjzSvtbdWtvERV1k26pVVNk5GYfaoqnzSytxFAfZDzP6JUtpzsY3c5aJGkiqJD2DlNqmNvSWUnpoq6zxZ7kAFi/EmWbjdq2TidAttupDTILlZzOkW9JvMavjowo2nxK+fIwob/5MN2m3lo5DMnKqo7A54WQ5Tp6lvtmDn2BbeMODRSNgUs/toa4gUsslFho/kcxSw+hZu1xA6yygXG18GKF9D45hILi1H98XKxXKeUkEuLqIsJLlA4q+iVcynJ3RN2y7SymWXj2mwhs4Rj1wYffAhJwU8KqtVmk4h3aJMlqwKBbcgi05z6qYsi6/CTHesl9/e7RplkmR6W8N68X+akOas+ZRHoRhMirVLeUI2kw7UsQ2nbKYdqEuhs4yaHahLjWMi4w7Upch5SrMO1KlWMZ9VB7qWXhP79js2lzpHPEYdqNOmU0gnl8kbB9IjOJU3pFHs192aTcQjFRbHK6gakEgk7VEeudPSoEvt4lRFC68iw6+fUo22UUy4HIuakukMWZ0XbPG+oEAUyGHcJT0zp3AFUoCeXV8SM/P6unwwv90zu0qW6KTHckWLeIJlvEY5bQyqIotjemturSU9llAvjttFPS01Lj0BbKugKugWa3obo0f7y5eLqW8LzZQTbLtWoXzMl41DRjr8lUrFpCgsk+vVLdKaLk+USSacP7BQsKkikF4ffVG21s7AARXhPSrwws5ARoIsvhArW+b2GQTEEkij1mOI7fLHAF7SerOwvH3w93lk+8LkkqQxDfCyzJDFso0ZpaNpVMYMKtYFGDgsqRGNGLS3LAUPUQkfJz7W78n6GXss43582VPhqufYRkFme6WzNQ53vSdW2hRFzqe/wy/q6kSJAcrp5cTwEsD5ADbnEpzEQWiSncN+sLzYXG2/DQ8XVypPvTJSP4zKnPTRwJarwVm291R5QlqzwQ/HYW+fq6e2JBMj2ALfS2lfkjfhVE6mSLg70QMK2TGRUea5F9Wngmo1gIqRkwpDm5aFYqRTW4TFyJnoAYXjEySjM5SjX6tDRDrmnCTqcalL5U9OSo+PFKh4XO56SC9B5j/Uv2yU2HonZCemeinwuEyPK/EmZItVtjoUGIX2Xh+lsgZEi5Ka47+uFfV5lARB+LFVVjXrtXYorUTrqOrxLJ9ajKN9CuC5QapoQLQoaZv6ydF2wiHV07EsiyFT+VcvoNyjyVVN6ZblEaMeEzJwtfbmI5c2pFKRlWS2/ZOqKs6kKMov0P16who2DXGkANyhMrK++a2pckC7KLd2uubfFyh3LXFEtSwL4pEbhR577hWb+VGET0ndCxMx6ohcqZmbZ10Ui4O883Np/7a9VKaIT0HgOlV3zLUsrPY16OdZ7Dxzx1yLwuIkq2wXeaSKWpJFKUlIX5xwraVjkYlZo3Ht0SzLyUuYF8TkigZMUlEQ77MpaZp9j20iic6brDfllDR1TFJRVYEC503SgGh5HoTCOAtsPb/Ip0EdzbKc29W6vhGVTNYajUCPRiLnvogq56WoR6M0l14v60SEy07VSAwybvAPOM5x4byfE9Atr/+WsR/i7XG/lkAhoVRiEEcrLFAMmaSikqi09bakJKnhkQoiETdXq40+xYyKIgFc5WsInHOIP2lMuCdaXghWWKGbECrMuZ0vR88+YzW7ALCKopZKMRvXyz8NURBPdeuUrLkHuWeL/ipFTEioKpG/f0lLA+1A/DTzmSPuYEXVixpUE1LGWQXnvVpHvoBZWXRVP529otiOUVUkDpy3SVM2VXG7XWjrKkhHXUOnKg/gUT8deXOP+M3Jo8/erqeOs6mKy9HtmjWjoVOVR2YHK6rjbMoNy6ptitxu/C0f3ktBXHiRj3PElFpDixVmwCM6zaHFegLn3wWalbjCLqqATkfeSouw86yGw7QVBQuY7ceWJ5M/1KAzAlpPMmfTGgGtp66h0xoBrSdv7jmtOXlrLfDMUCrLdL+rN2XTGUWuJ46zaY0i11PX0CmPIlEaZskqxxnmWXWGvCuKVNjXHY5C19NWamXyeIVgRZ1TZt21iRXFdoxGR9njYzh9l0DpVPPEDsj69vJswrnQ9jNSeiUXFZGzujdRxLlkksp0s5okzqUgyemmqkjX7Paq8OzrWso6NpksdmZxNVktm0zWMYpD5nlzNWkDRom8gPwTx+vVyT6fTFqwWm5yKpmgAyL/u7xYTVWPT0lansW29/s0xTWMUnkYym2NhkCs8+y224WoiTjV16kDh5OSiaiZKcn0NHWOqueX5w+rCRswSuUxV34o/O1YVn6M9yh4hHlIVUPvogSTBOwKMs9xeA5VKQl9EVqJoINjFrkGOk0iBCK0E1Ee6eobrk6eEIEQrcSUpbN5+rJ4Tqwl9uHlxR9Oo7ZhVpO7fv1Uroy9u6TrKRySykRWhR8W2/XGBz0+iTR2NnEtXS2ZVNRqU/uZt4vHgg6rjdc5lUQQDtztKIwVNVxySeu1ES2ZVNRvLleXp7J+m1tdnt6bWk+UcLNKfF9qNVEdnUyYy/suE1lzd15GovbrTeD3ShP4w21o681VWVHDJZNE5lyrdnsDQom4OFmti+FUEkE89MorCVNWmUxnJ24m0oSHbSZyXq6n56WKIJxkxaO/Pe52uPBRHGerrXHMUEsEp2SiVWbBLXa3fT0WOqKUCaTurW+deS+YiOvoJMKyaLW6wKkkgnK8WqfEqWSCnF13nOgR3nicyAnKje3bvRqSGjYFWau1Yi2Zgqhv1xT1rYqoxh/SWrp6fIrSVl2HmJCqimSOktYW2ZDKRGbx4+bqYr0a0eOTSSuiO1Rh9vBCuVp3OWWVyWxcYa0lsMcnkVZEpOcIN69W22gcEMrErbd+MXNwanx/9IBWO77RcMklXb58taIoziaXdbWiqCs1SS/XG210bDJZ6+2OqO2HsFvoKDis1msOCFXEsQ3t8hhV6y1Li3hVpGbZbbSuIVtGBXlVRCd9a8rrGCXyOuefK6kbEMrERcmaylo2iSyYZ1uUdc084SIQtuamquI2Kg3mB8VqbW+fT03aavWyz6ckrVxt+b/PNzmEreTSnYyFZQeX1zmwQ4R46udy+A3H+mQAOtIrTinaxtj5Clcnc45dSzo/O3CLHwlfVIA8cmWQhlkZJokpH9MsfXS/XzGbjL6AJ3MkmKrVOw5cJ43GqaKUveKWlWuM6Xp2FZPrCc8L0j9X0d1JhA/J9YTT2kBaSrqYscKoQSB+KkAtAfUZzRUFd4SqAtfYMxwIVD16PLji6/Yqt0DnhFdTblrhh6o8TVuxLMIsISergnIhZgk6SWO4LEItISRi4Xy1sae55VOTt84Z4J4+9bO+/BLvSltBPYkau0HtFVReVlZUOeBUlBn9vmr9afkU5VXFMViz++0I1QSuPcnQnE3cofi4qr6OUGkObfTcXIn3+9F7g9Mwj2WFk7sI38uuHF+//+mn919kE/c6lP/l5gbac1OdGq8T7NVc3pBSkt91YOiMlmhTKIe9RKyrraEEK4ayVzDLiMjPUj9G23LxideIhmCehpaLMD/TVbsHGBf38Qp7TMKxU18ApbOfEq8n1xsq8gaki34LupAAhUBf3qQY2D7pNvwwOAOIolSSBz9ngX+Dcu/nv2z8v6LkhXfzs//Tzccb73OR/YaDynuLjhtvFxUJe6uuQfSmZCiXuX7U5OKAAqrgWFZZ4qPwDpZxiCsgji5lZVqTkQOKzHmoLi+ADdpACui2Cb58DczXYQoIS5yWWSF7MVeTsQcqoGze3wbhrKfyXh9zNpWk6lcy155arCPYmdq43LwZ1MaDrDaCMg5xZ2ojKCMHnK2NsAZtIOdrIyhfh7lQG0EZe6CiNGb8BXL5iqFuSkfIS00BBPG4KVgycV1nAVlHsCLi2N+jqiIT8uIuCsisHLN/6G5FkdTLXrCNsBIfFzp4FbxR/A7v0DGuiCgynsLx4BuWuW/ZunS0JYOv6pGWpSJ8cXGxQW8uzun//+Fi8w39avP6Ytt+dUUi08H6OG4SHM9RkZzjXXF1eZ7sLzf1n/QvdHF5sdtcXL6IkqtLEr/Ksjg4kDHQGIT8RoaE429JFp3XY8Jz8ut5WaGA/JfeKn/z4vzl+ebcf775w+tvL77dvNi8asfU3+EHNpMNP5M8/WM73vRZlLaUeVsytyV6qgNpmiNq9G11/kD+/M4bxOeYSRbi+E2Iy6CIcmrrP37nTb+rh5ODPCHffUdJaUaTv8+enV1/+Pj5lw9vP9z8u3998+u7D5/8j5/e/frL++uzN2f/8fevZwUZ+d7h8OvZmx2KS/ys3oyrovR9rYtMSN78x9+6r6+zYxHU35KG9lhle5x6rASFW1pSnk2/JQWdApAEHGMycXnz9ew7LvHNx4/sy28ekjgt3/Bvv//69evZoaryN553f3/fZArJH68sm2J8jtk06CstZLUyFq0qjvWXUcg+H4Pzmve8xNUxP0c5yVVi/Ld1e0Prwvk+CFiUPEwGGH/8yizMliroEZKSlMiKPmjDQp3/N/pfjwZqTd6k54/MDlwXSTFF/MczW2vXOd2bpPo0FdS8z9ofScfvo5JU5qrXpA5/jrO98LdtRf+oc21QqM7rX/phwwSFxZ0QBidxtK294dYv2IgC7esw0x/Su+SKxGPthzDAwOPu9Gdas5qqRgcjxBBRWa+6L4dVCZCSLCb2mA3b9GRVkcVzgWqblPez8tsGOKp8nBxVgh12RaCEd9g9KIWLF8KRYVeZJyRcKc4gGiQrqwKjpH7I3b8jNXcu6PQmofBnLm4uVO/Z+IUwdIY/82ue3eOimf7PBSpQFNfvWuVIIcwAkplVGqfYEej5wljGGOf00kZf4pNpWo/BP2Oj2nRWX27e+3REkKU4rS8Y9nqyOEpvcUFHW+dxOPil30SMur/BT4fJT6yxaFo6Wjym0YNGjx+gCpF2ewrTr7UBfcKvnMLgOwpxQGkY10/ILP08YWjru0hhrzFAaYDHduu3BTWBQN4kxDwGS6YKGQtYtwdd8HlmYfAJ+rBGz9kzGrVpPv9pgjcJWBUoLdmdp/kotPvrjgNJ8FlfOQn0hBqMG5zQ7VH8z9lkUHsSwpyOMehvT8awnOIjrlBIGo6nad2vZ9qTpdrEwixpFkuf9VZ/nrXL3M/aJbZn/cXTZ/21m2fTRY5n48XrZ+P1s2fTVBCiXgL4vF8yxVaZhc+zcQ62w9GN/3t/6scleoyikz6q+ZfbSzeWHhfXqReRjaC6vzSEjmPqctIxHN2nwovxD6QUdktjdKt8MrswiMk6cKVoZTEl9Pd5lM1Yail6b9gwG60+eDJcyPAzelaKTJOaRARZKVO/jMNlURw1PfWsgvH3Jxi9CUeZR4qaelhtdL2oVH5cXmyutt+Gh4urnoowKkkn+qgPt5AqLQtxy/JUmUdtUyKGaA5SeW8/Xn+49t7SfdsP/BhJkJRRfdYximfrlRyA9JHGcXv3jHTjs5eDkqsrg7hJfvRRkdy9Nohb/d4cRpRFfse6I++63j7/he6ev//xy9Xlx58uNy1cuw7royDJoSHxXPU3Rdwed9LM1oYsUAKPWUHrDJIjMCIdr/D7FJCoCfKbBe9MWqt1wfN4rhs1hcTgdt2RBhLaqvs8KKBLFBsdwEOSKffs8NMUly2WgmM+QEPy3W1IRBSCQ7YX4gFBY1LtHUA+bBF0E9LA0mW8KAXvoWK8NEswRnVQ/mP48h/f7edGyKaQSQld/vMCOs8JIpki7lMUQyOTYQR08kucoCjeZg/QuOD9aPlYBru5NQJTUBe18+iierIZHjDmfTi75mIIOTi+AQOd8IU0ELT6uLjf6rUCrVcvvbIiOXPMe6CSua8S6FioBJOvVfHFicU1v7k4VZZE0tZlGKe7XakeB/MXptRj7GkIxan5MGYZR6WmGej7s0dpuz2OU3C3KQpx+HIJzyK1bOVx6uToRaml6cUhDS2K47k1tnGs9ohWm19BQPpAzK8HKZplglJv9tvF9gu8Vy80HUi3pEUlSMzAV8PYoZCGvj0hIqMeROa0XWQ15noDt6GuPyny8qicmEeVsOIkLO76NQAHmTyb61j1mSMWq/5TKxqVyaMpaaQHkRgX/UONaRCl2do3ibrHKS7k7ako6gFJFzVmovm7mL+wrBuZHjvQiBdHW/p/LOrbj1dXbNUVKUenGTk6JUZLk1+f0dDI3BaoS7xBZJZ4aTyaZlbcE6XF0WEEpQ55EEVp0XAUQ9pvDcIHh0gvFQprjuPwPYcW6tGURhWjKIVCCzSKoF5HexHDrbSjH4RXWE8chFda2RvFkK/bDSIoLEsNwyssOg0iqKz+DCOorZIM4iisBIzDmxRGheWBQfgCJbtjqiet0CwjKssAgwilXuVQmLsPwyvNzMdRKiwdpQiiGFVa/dKlNN0exFCcoAziqEzAuwj0OJhOK0z7t6azUurdeIS659GJQSVphafNtU4E2urqhMeagupWVy/G7FkKcQR+8VQ9PG11dSKwVlcrAl46OyOOQ1tdnfB5IZ1GDsIXmhnHmkKdCKVewePtlE4UfaPWjY1ODNZwSCIkURjGmB3YoFc1vG2Ss3NxssZjEi9PdlkqbQzH0cIk9PhhEPr38tGSZZREuoswjkazoXGVohOPJrSsb7bQP/0UFUV27796eK0rfIJEApE5ymsApGOyxYW/efXQHpdUxmoKgnE8TXu2/zEiZBFNGf1tVCXILKX11aaoCGJpa7EQP4vlBx7mo5O5sAU5fdpiX9/7NAMocFChdG9jALW1xwJRTx/s/gyN2V3X2LLvChxjVOL2M1sRf2CHC4Kg+VW29DDioBPfes/Ca+Ae6l/pL36Z4yDayYeYY9R6RYx+No/ZXPxjrxH6dGFN2oYtgO0wqo6FFUSyk47SF2IrNcKj+Hl83Eepl6PnpLfio+qyzajN9BbXsbgDIqnvhDUf67KmWX41gKEU0/TXlnYADG2FPqaRzqXbebLbe2apsGK0TCO/TSi8YmibmkVsTd3dtQ9cf0v+MMWIMMavLy43L1/UP3afTRHLKCQ9VHxb/9R8MkW7T7bHsv6e/WmK8/s9uuPWYn/KcEpMak9EfZ/1rhWSb1uXV812ZPsNPKJP7xXRPVKFpQ4D9OBAwIa3d0Dh2bsqLoBdKVY8lWaA3HuGGRj5oLAHZQAbpfRGG5lD3eJHFwaZOiZ2QMBunCocFjCAZ0fO6HDPAbbSOM4At3k7DgA26uOqDnxNsJtyaI3dHLfommtJh66POGiu4dF5ewoP3DRO8MgHhT1iA9hR4+GGoG084OG7xgMem1VyGNhBRcxKsEo4wfW3qMAJrowZOr8n5TGnVyC81gdI5zSAvusZ48Kmw1HiyZI0yklziOXLuCY01EeBk6TQ1heR6SKSn8HRwgyCBB4zQQE4KA5+y9EtBsfdOzBAW4MSyGLGkA9oAy+XPTDqAvbl5hIetv0aGrZzxuUCuXMID4gcuRDdnPnkVjbrr2Zhe4JhkSMI6GZJguN00MPvjW2tiO+zlRKEza0/R9QA91uoNTiMDUbytDmiS4o8fWGB7QhAArbz6ao4lhUO/bLKCiIckoPaxTVPUwcmLz45ALecVwrh22dbfISRdKfbDNlq4UuCDbJuosABX62GHGT8Bgyc5eg/j9in5wGpaaBLDYe3WZuZg2ZuzHIyBUorZ/L7HC7SwLedSNnMcRriNIhgKHo9elSVPrtbYNyXjGFFTZkbcJX9MF3oqjBenBBijppGJ8i9JyItxh1LDFarZBJskHUnBQ6IcdMSB218nQDbLmzNwfPG113xHBI4KUNDCvgs4PhOy2i/F3GXGQIWJzki4LFYsNZggc/8PonTEiDs56UUzEej13O9213dnHjjlQ4alMAUbgIpIim5v1HGkrv9UIRS8SCiCJXeyY/fiaDaG7RD/+ul9PySIlhteSishwxOWQyKxuyvCNV4YG4vIPPPqvk3F98vKoWZngSjrMLJMwXmaEeFS0FyEJWrRTMokaWW5qJ3k0W6WTyK7xe4QsUeV9TO8vswcrhKYXgpwRjmuC3aUeFmhhxE5X5HgzI4Q9gupfe/VM11OVLtasAGL4KQ1syoB0hG5hIh8UTC4dG75uotrQhwZDX6jPgddaGuaL3uDYnO0UnzjTFGZAfSuihpMRTts4TBTK10HVEZLS8ySDiV+2fKYHZ2i0ZwypnIrri1Jam+ZatydnkRgNg5wCU94qC2KjyA6hzRtFpUrSICGGlRhDqGmN5d48mqP6mmg8flMnhcPd5BXOYf+FXC3Gxci2HkjvfVYm33/AIH9/HRfNa7eSPCZa+xeXHc+jSvgqqImdMPksT5VmcRq1HZf+OJOjuP6SkyO8WNzD2a9RG+EKvyzaNxRwX8XTsTkDiWjHmXIjPjWsdfakKWYi/uBSxFlNzAn4saMaMHAWk6fepgyzDhNczMa2V6KPy9lxDvtO3QxBc+c6aHEj6mKIkC9qhFKJtCLSJxBJIeo+jxZYByG/4c3RdAWZPjIspCYhUCB4UDIKt8TAPt+JOm80AmLLaNZvNyxKAVmOn55mLP1UgjmIl9TVCmNcoERVyjTJAGVcIEYKZKGEEJqoQtDoCsfpUQx2cPu5S1F06fvtzk1Q84MfckHvcg2E7cYvJnHGdzo31DMHFlZWDVISpCnz6g++jxs1+0ytdPRvDP808qqEMU0ZyzJnWMMp1zpaqFcV9Es7NgZaAtaa9ezV0VVEeJ9vOOStVRjlEc+gvPKigjBSjBcWyfVUFgnajggMj/2ve5LHGopwJ7JCwbsKpjLR2VUkeZP02kjsEmAc8vz+d8c2sg1Q8Ihr8dSW8a4z0KHpfPdNpB74osobt1sOB0+48h1yzw4Oyh8BJXTgjKcm5FxhDw4eXFH4AQYbKKPrpZsUUsa7Cq8MNi1tOiMs7S8rYGiHUfGx6sG10chHOXanUw7DOaX0mxh5lzJqQOsXiDWR1m4WC1Msjevls93IZz82N1DHoJCaLmxIl1oRc+C26ONncyWgPhpTVEPYzfHnc7es4IYgSf0s3TLLjFlbXBUzpVvr23hckia1Pns6491SHm3HNoIATlZs7JjBaKdbmhIN9ag/CNAigckJ66BVu4ya8ORqYCm6sLe3PX26lsCam0rlZ0ZAiRuiIi1SLcvLKeNxX2nTi9UQmAcfnyFQDKnGt+HYyX9jUdYIBe0hOLC8+p6QGxiWh5jCr7ASjDy7LbCERZFdH+yhapOhQYhfO+UNSBogQAZXn3SBkGYlZGMcj03Lo4chzrnKpxSuNBMr0JaL8SRlHs1iw6hGYOTb1N+jhF2xgbD3qmqHxWTU895yha9p5jDl8+pln6aD5O7wE3d2DYaevSpsERgCrdDzQBJt18ElXRvPNHHdDFpwH0gGymOz0glfusRnjsuegSNrPH4OCZPiYAzXyCWBiPqXo4duuGPSDbsX4Pqr0KBYEV/Q5i77IqjgFEZYNqWRfdVMwCMZ/ExaOH4mifLlxMlgLUW1Yyz2JyGLZn5S88hqMKkWTa3eEUwS+Q9mKEGIVY5g6V0ayLTDlc6idHY7vy7SWb9r2FWro1phjbvy9m/ZprQZimwahH6mL3NwpMU9EH8aMkN8/bIZJlDcRB3vm7mPcBpIhjV+b58jh1BW+cnjjJ9Nclm8hJaLKx1IttU0iTvDQcOvURjPYG+gB0iqvf9fYRyMhk9vFbKUCOwoWX/eTRb61rBIGwycb81uhMSBu9GUcZtjPD5U1TEJmDJg2EpcvN2jCmRu1g7LqzKRCAojiad1KgBWQxihrBWDZEPTQ+C6I1ih5VgEf004w9gTx7/RMG21433T+2V2iwCy1A2e3CuSv62jD2ahYcBmjD2KuxHcX0ocyHIj2UeU8Huij2WthBCnsxJucxBDAFSsMssRpN99HKudfodFHstcw++qYJAqAkziq5Mx0bRACN3D8fgLZFT39KSLYDLxrIehBbUAfHceUfcGzT7bJduHp8YoFQPw8PICWJZp/QVYpPPm+urBv4DmnhXQcpSreZqFhWSrxnJ/HZDdG7CN971+9/+un9F/6Pqg4JjP/l5gZIEYOqVXVPiXZPOScoam62Nvcixh/rgCVOy4xePW8fEOp/0w9TDn5vsoZkF72/4vPrqp3bEDpPav37/I1KysJjjL+evfl69h0R8RsOqjcfP7Ivv3lI4rR8w7/9/uvXr2eHqsrfeN79/f15fXPinIyaSenwPteBzjEdStOQ3/ANIBatKo71l1HIPh+D85r3vMTVMT9vHQhds49v0XFzvg8CFiUPkwHGH79+Tb/55ju2PsxerPomp+8nFDXT+X+j//VooO+8UXr+yEzDdZEUU8R/PPv717MCJ9kdDslXOxSXuAv0/oEtQpfkl//4W/f1dXYsgu7bJ2HCEO/QMaYGJDH25f+zoYEN37IZIMf4nJXVn+l++P8zpYEp/5mN+PWsed/yvIwDNhvG3nlQdDfViqfUeB6DJv6aNv7b2bOz6w8fP//y4e2Hm3/3r29+fffhk//53cfrszdn3/2JpP7r12/4cZ3vv55tzi++npFvcBpkdARAvvr15sfnr7+e/YlwElLOSYKkKMHfi5L5trZ+m0qKR6KREVb1eB2Qf79n/SiDOWOoJAD533e7LA5x0UHX2TgIMxNyW9GwgpBN+Ihkfxuadbk1+JE/stEAkECkQNGnNzDJxTpT6JfUrwL7hpXSOgdGmrxalEDsgJyOFeuTz93mlwXrBHzgvME1/vRmPBgVyvPm/VZH6HG2d2SjobMq/460H66YLoMyp15dSidm2g/9vUEqr58w5xZyQ9Fz4eOGYOh4ygFHN1vx3/LX5sGwqa9tnw9HXWgfrNu7sP7EY6MDmjBBYXHnqinNEJmwch87zptroXMMV/lBHYW6YqErNuW9q1K19ADxCoY7OCrI5fihb8cU/OnjVSxWBE5MRjoo1vsVmBc6Rx1hvfrmGJ1bzI5EMMb9jh8A/Ewym3w8FhHlrY5hlL1pJiheM5D3zCJ6zei8jt9OfNinb9xMYm5wQs8rYIBpDJ+lCucxs831eU3YTjC7DJrmmlY/wPMeDph1Ys04ovFQBMbw5eY9GfrwZccSWny7oOkHqEJkQgBNIHCADpyx+I7KZ6+Z1mc+3IEDK2/nLsBFZjgtQmmAwctNO8GrTeMeH9o+DT4rmO7NxGjqqV5H5jRNYzLYlEWjXtvnbbxrGvYOBDtD54Zw4pzZRcXnryy6NRyl6G5iOaNio6WCfnceh2a4poOqdlix2qiIB/iIKxSS7nLNoRHNN84Q0dX//7MNPbfPamzn0X65ypJ6c1p3YVF9FOMdG+vMhp+JdV27+fsFbUtJ1BmA9z9+ubr8+NOlKFXqKti2kgaCuOGpXWQzr5/J/nLDG85hsSK50Pmprm3m9YzgtenxalGeCHXaMOkJrUjveMzBlYpg1aXObqEoZ+OHujrb5mOrH11cXuw2F5cvouTqknccpjbi2rx5cMtMbYF9FCQ5tNoWFE5lOywDFFljgmncHncBuMgGFFBlUT8RBCyTo0LqrFyYk6OC6Qzq18VAVXJMMI10ZYE7gADV2cOF05ogglsGRZRXWQEveQIPpzyv7/vB6uWgYCqxg/KKgcvrruTv7IGqbFHBdO7zoIBvo1pUQJ0RvDkbUFCVfp7VbnPApbbIYHrb1yBBtbaogDofXMh8gFXJT1SDiuSYcBpR6EAkB4VT2XpCg9XZwoIpjUlvDK6zAQVV+bBF8GORPjC4WrrNFqUOpk0iAjj1uH0HD1Z0hwun1Un7H4O3/7GL9j+Gbv/ju30Ir5KDgqlMSvgOgGOCacwL+ErPMSE1+mW0T1HsRGsfG0wze3ISWmwDCqayxAmK4m32AC51gAyn18F8tASej5aPZbDbw8tsYcGUuuk94fvOo5vO8wjfe7avhsMKbVDBdN6HGXwJbUBtVSb8cBOUwD6e7fbWeMcMRqII1snullJQSSDZz9PLVvRSpe7ubZQGiru245MmqMqSSKHv5Q/oRvXLpF0sFcMLDrTxd8h0OJs4Zox7uuve84etwzyOa6agvkWlbek2lhlr56ZJh7WLZcZaVgV3X67D2sUyZKUPa2qTNpFMU4qqo8JAe5zSJtYyq1oLNG4NysK4NahLm/QUAk8Nfxi1i2VVWjRZu1iGrGSIiOK41ObtxbMpp7q0TSQXJabKsjg4oEjW8VgWuDmD1DdxlS3Sqm1s08VXyhCNEYBpR7ucUr/Ae51+qEswbz8mMBrjnznrW4qxVUFfZs4LzE8CmquZ4oCVCeCh3tuP1x+udUd6b6nPA6NKqn8oa5RJQVJGtYv9KFaZCbP0eVRwO3SfQhgXmRpKeUQ3K0ZzXCfUUv3eOPE3EjKMbmmRvcpK2qw19rpLZmMNzDVocnVlpqEf21hDkh99VCR3r400DGI/1aaj9kKq23aw65On6eHb68LyTr5OW/3OadPBD6I/9T6+Eystf4O08g5sEH2tAjhnCnaB6zRFpuZWLi918KbAdJGfemnhSlWLCk8mLytd5KfaUnGXevpNVXth06z02VfiyY1RaRbxtHq9uF2lFsHZjJdHbh7A1GkfOFRwCwAmzuAEl9zPA6A63Y17uTcVMHH6pwqWxaV3KsvGiuIaMNeNtf0wZuhbpbyU908iE7TDGhEcbNWD0teiQVY9SAP28CArIKTEGF4iqzlQ+hqwU486+RXyE407Obu6VZsY7eCzh2CTz+1V+gJXqNjTV9UrosJemAAQRmelsKwtF1cp7yVIFZH09Xzn2Wub4IGoPCKVTRepuAYGRlMJJKrUUHXSiVhTa5UHNW2am9lYDwGsPlmraVAc1Cd7bRM8uPpkL+6ofZBI4AEDRpQAB7CWA5hK59CVw6HDwHHKacYPAwnqDeggWtOKTrBsMn3oVIYtM0LK6xDhRB5QrDX+VlDZQVpV6yFozl6FVti1XBK6APrU+85hOTW0Am9TJljQZR5QXocIV5js9AnATtwk18c1T9MW86OiPd92CmatI/WO+/QhbAojh8qLLMBl6aOgeVnGQtcU7Km3FX2DKhd1nvbm+NwQAj5P7HRNwU5dBVsP7Ceqhi2/Rmlv43Qn4PooVpneeaSnwwF2UQhE2AAOUCEpUdS5CpzGDhBQZe0BBk5kiweoEbAUDvGsBgBDUI3mZyxPBPXkO4SuXpskvD3H3UcByg0LQWOYE3cBxxDH6PE0zX/NrV7p6vBNheti2zQDNQo72fUqYcfcrm3kjICeehXjNlQuzTzJvGp1sZ/qKROchMWd9hkT9qjICapETSyvDyxVXh2aFb8u4pMucFymtLQN0kfLWhfxxK2l0i08F6bDQaZy+L22XO9OURvvxIajrxmdwGz9R5RUrUfjMNuNIxt3MxTIiN2a1Wcul1UO5IjS3otsp0Jp7CpSoDFSXWT3dzEqD8Yauuh2SugBPzMRTcwnfRBq9GQZbYT82gO7ap/GEk17tGUoqPJgpGoQHaA8GIloYrouD3G0NS8PJDIT+/bj1RUbESONpJLIngjgqQ41kygMY3yPpNewpt7fVY0sGKmGNl7Vw6jMVSd/C9lMVPDnIuVlubOSR5NNRnahx2V4QxynfsnH+uWNslB4ouzpyqYOKpcPYeq2Sa6fLew/PKZxE0dBDKmbqFbc/jaqEmSa+hGCnZIgKoIY2yjpEOyUkE7USkcT305FnsWPe5U9rnkhPQg7LQUOKpTu7bJnAGKnR9XrwbwYPQ8Is62GdpvYtho2A2VW9c2om6iWdTWLVZygL1TVBsB1x7DL0krtVZb51FIMP0VFkd37rx5e6xc7JsKbw7LLihqQsJIh92sQcQMsCHHHZIsLf/Pq4fICQN4IDbwAjV2EVY+5irvase5+TANXJ6SJYCc79Yn7MU2I84Ta2YC3i2jlZkV//Vo+9oNy80Mylb0hozAfpSahU9FeFIPcILEVd4YHjFq7v1NK+tCHHiGPYUiXFQoDiyEfj2JGGG4Vxg4DPh7DjA5rmxPbmLN+qEGPsI1jSqlytWbEqH55ZkpIXejr8fEYhnTUGb4mH49iRsi8xesRNlEMCbHi6Y4hJ9Y6wzGlpU6m9Sh5DDM66i9aj47HMKMrtCt+YVPx1c5iDfk0zltNCUvdZru0aLTrA4K6hG0kM1KTSmFZJRQvjw0o9S6KTSiZP109xiaKC496hh5Zm5GWwuYRTQjb+k203gScG5zpMWo99iYYLR0i3TQ2UcxHg5p86n4whHTMyxlS2o0esvYiGrmXjHz99A5jmaVZ1b/tsOTauLdl5VBhWjsquabTWTZkV/OmO8xTG2e6tH9Dye6Y6tbQXiwzWmXXegNaOzfJzaxI18CF+tkXIaHO+YkRse7pCfFMTo+XxzCfyenRabgEmpvJ6RFqPdM3M5PTZVR/cU88k9Pj03g+bWYmp8mn8RLazExOj1DnqbD5mZwmp95LVOKZnB6lxgNDQjqzUcIwovk0Uo9V46Ei8TRSswOzaXXUHhQa8mk8FyScRurRlRZdltLDPkM2G2OqvtEzZNR6gWd2qqxNyiPZkBqOBqaRbebretyWDZ+iG4gBpZ7LB/F8XY9R7ckccAeWAdFXyU5PCe5csiY6S3Fq6MKSulbf4rCKS7885vSNXZtDYLWLFdszYHSi2IhCQYBjXCDVG7O1Hb2+YbxpGr1aqLfEpL6hK01ElqRRXuASq2wX2qRhRASQhLxEK+SBiMXpmT2rk8ozxmoSqHIHTdFEzdMTHbB1ljJbB8VjXin5eNMTOsQGKn6OxI7B1yxvevdQZOUNrko2j210wJZ5iDBpWFWuy2hJ7KFa6guCxIG+HqqtvgQFLgT2YG1rKeZuYBLY3o0VxTG2rdYD2jiwZh/WXuHly1duNPaA7VW+3Fy6UdkDtlS5d1K392B1Gwe/5egWO9A4QgYdM4B3NkNs2DEDtNgxOIxl71B8VDk5aWLZDtvJ+MbqemCtUOmZmWUgiNF7nbVVoXJafjYjuvQMBpkNKlDhrhmUHY7paR2Bw0rmu5SuRHfwALLJ4IPvM/ohznEa4jSIsM3sTiB+gQQmCdwy22MUV1Hq3+JH+BTMcIAmgID2x4KOkjBlAU8Eabmox01Fp3ymiRiygCYCYaRwN9NMeoMNKpjMdVzp5dCgcston6LqqHLS20z0gABUehDlBzXHZya6O3QY0VWB0jJHBeF2nIBFJmeJOSh5JbBPykHbfYFmQpy0OAs8zhLioiWap4FPhuP+a5kKJjlZjv7z6LRrEDKAinecDbMsLnLAUYs7R+IiCU6aJzEFzHpDVJU+8wgFKHoC/PS3U8avOpRIG0Ro5SitcJFSt63Fsaxw6JdVVpAphcUCT8/cdG2HfPSWWHSLyWxZXycpMiaQ5OCiULmJr6O7hdSulrolfjaDposfYCmchYddEtphNhexWf5cFt4ncLgsBCp/gQR+Lg+tfITtYobpSHKH7nLZx5H4KYvLBTiHiYDd8p2s1zhSzqFBB5j0bg3NTPjWRUQAKl3RGYiZbC1/IXLJ/XmnO5PPssAnwo3xhQxPb1exOTNy+i1Fv9NiPNXC44fGhpj2E8IOzz9WUexCaAsMqtZy5WBJL+B6QR+W8BZZrvRGgbbkHjaoZqtF5CXBYKvGfVCglbEl3Q6WxcbwB5SGsZLbPkP9fQJQ9fZ7V0vSYTeu+sioqnBZuSs0I3yYHr8Bz0q113yUVAuR4fX6WzKOSHDlUvmQ4+mvRy6MHuxt1DxgNMAErUMh3kWpxbBzQWsfG1Sz3UB5STHcFGUykHIhtwGGrenWa3tjybPooFZu16LZSSYX5p4wwNq9gXdj9z467Ij+gINbjWfftc0+JoBV71C3I8V2i6mLiuFWUkWzHBeSe9jwMygXgg/az8goqAVaq17S7WChenaC40p/n8DRDMqF9AG6sxmUC+Uj/Ke37Mieu62yIIv5/ZCTLz9GY0V+gUheILsz7EPI7hT+AhXA4KaBAzoDPpOIGRaIDe8ho83avFoGAA0qRRaB1z7DcrpKDuzeg6VP17dHgaLYN37NSeNxSWHmU3Z5TrOEeY3S5q3IJq5G/k3J/WSn4JhnXkAT305E7TrSZyd9fPr8pcJ8cEGTGM5OouIaxoIqk808gRD12f6CFt1JvU2f3TRHNj31NpY90aZmPIKjbbdGv0cie32UVdc6McavLy43L1+A2KGDMzdHh+EJMNc0zn2yPeo8qjNvF4ZkbhIW3RsirWmI3+/RHUxFYUjmhmDRvSHSqp6GohDfo/gWxBYNmLk5GgRvgvfkZljUN7dNS413xdWl/TFxBvOwv3yAOSzO7E6T5pc5DqKdikPAcfdJYntMlteK88S4zg8qr1QW0LHK9lhveDt9jJbZqMAxRqV129TANTmwoU/MNuDyt2pHWcrT541EelKWJ1dr8/i4j6wyKkfPgyzlx6FNOtOZCryBqcBkWsuyhO6g+TnyydT3zmAMXNvJGya2rc8bb57mNJcPqIROaF0g5SsySomeg7ZczmiNBi52hAqgc5J8mOI0Bw1k2XoiCa5YBA1cFmDFGum0H1r22ofsnp1Ib/ZrIx2nrkKDDZufCbxpZVrC9BQ47bcwFhkMi4VVqk5WaIod6VeqA2hJ4Zj2xYMDeXPokAWhgbXO/UXR/5Tr2/M/TEbo+fxkzWyxehKLmtNscZyI40ux5gvkHcZsQSFBmrVNqtXronjD2MbrrqRk2emYALhec6VscabjIlxg93jhFTZRYkl4rxfP2NwNho6h+9wAWW1CP4y6Rg6zlwLs8nj5QUFRUlkMbxDXKqeXn0hQUWCZ32WU5DE21iFAAMt74A3SbXzEVZZJRx8225yTuHtUVT5p9+6iAPshZv9EKe3Z2TET8+JLDC/BXszN1hhNvkrAPDW+k+e9+uBBujEHV4C2e5sipLo9LywmJHLDrrts2G38NUWlQaJLhJ4S8lrlYcZ0hg/L0+Mi28pHIZl1V1HZHY6dnWJMbdUcO5nDMXhrhsMRjBSzm712soQ45rLCR/I5ClgrEW7tpM1imcuLLwOU26kaQ5iLydF9AVa85sEsBOIiykKSAwTXUp0YCUYajP0WAc2Flo9pYKdshGAuhT57k5MCHJWVZVMmBDISxhJYoeBWsrg3p2ca3+o1rUYlzOvXXRNLTERvli1s1kwT2NyHmSJYFIFJ4TYTJMSB7MyM7TTFge7MzKTNYgF1ZmaqxhDgnZmZrHkw2M7MUJ0YyUlnZq8Q0ob9rshM2QgBtDMzbMqEQObCeAUnbbWhoCGAZa9qahoRgrGUOLbSMYhuKGKP8siEvYlnnHZD3jaiDbFfP6ocbaM4qhauMkpkTGEghnoWRVJn91IoQ3KQfUmB1gl2ITnfxDej70V2MdDd7pmFDZeorI636y1wCe1LF6Mam9EmoyqyOKb3be2XvJhZvDhuF720eP75PIJsq6Aq6GZzehujx6Wr24vWagvuFO3Jbklbls+lMnnIyCDDujROiuAyrIt2gvQKZhNiUhTOH1hs1dSSwF4/nlVyAHYMDqgI71Exf4x32qhmJIr2e9umi9Y+o1teTmnS4LGw7VLKIKJh/8YweJvo7/No/jXdJRFjgCe1qDPUONsyjtLXNIXjuDZ2XhxILfGrjaCAt16Vnt+beej9WL/W7WfsWaF7tSvvlpfdp1YPsvkL7a25uTtTse6mmHMk1yck9AYD4gRLy9dygnm540gn3gpMcBIHsrYYqPCMxw/lxeZq+214uLiCeJCbJcQPozInIyrlPKqjsULY0+MJAdcctHL2Y4m0DspJrFOSKbRqde1Zpi/Gm6A5NYs4ISaJGES2ORo0Khg2UvogT63lW61AalZV2nwuFEjX9XSmQBokYhD5n+iE0OLZ30no6hCR4VVOMupRd6DDn1Y2Ph5UoELGuZC3pPcms3bqbz1K5n3qsnN/vTR6XLTH+b0JjHHTUx0KjMIl38RSMQMIYyHNIXxzHX0EaxnLvtOVtRh4Sh8LKpGtlh6C+fnZONqni96CpDoGEMZCtqmfHOeng1IVXXxzCajEr17InXLKtUyBzEUR4x4TMgFY8DQnFzQEsRWTZPN9mKoWjgEgxS/QPYScBgdIEsn+O1RGCz4wNLUNAI1F1g4//fsC5ebCRiDmYpafQlPoL/XfOlvquX16DN9GjggLSpp1szSPZywRB3nnIxnFFr2ICMlSlm31G6OYy6k91vp5Fltk3xjFWE6cZNX8wpRURxvdWEAS0peLzBV08W0k2DWBPQBzEXkpew1SrmOAYSVl+eVNJSUGL20KhNB5x8KmqZKSDsNKSlWgwKIJGUCYzxVQGGfBvPco+VShAzAXcQvQBY1AbMTYVd8egIWI+yKqLEpHD8B6HgmROSIoc1eTBI304/4BxzkuLPobAZD5imwZ+yHeHvf2soRQVsKCOLKaiA8xrKQkUTnv30xJSINgJYOAbq4ARnJiLABpiw+PaMjSf15E0Axwj968CFitK02gLOebFkuiBk/8LUx5LXW0IAAZBZFDQFLqN6AhSkwDBFKQLYuOEApCGH9JmJYF2vD7aeazJw8CEK2L6BDyyzirVPzz64gWYIJIrbKCQMJI7LAgpOHAojWZ4kBI2u3CeRdOOpoaIAhRiw+T6ojSf4h0XhR9BBxCE8eBkJSjW5hy3gBBiCJjbxBNHAekSQBqDexsxF8o473L8vUc+dhCDAbWsVvNCEdAgB07hCyT98sWhFntsgmAoERZLxPO4zkYEIHIFGC6Hbs5ED1Ehxp1QAjlOGCjDghNDRDYqANClP7jffOi7BcyZsBAxNnsCU1xoEZpEJI4DtgoDUJTAwQySkNpmCWWm9fzeFADSRBplvt+wxEghKISLBvHc2gQdVNMyHk5iMQOa4VjzfEx1HlDwuqc6YIt0cIN6lnjcfntZwTypjYqIoO6OdHCUWzFlOkGQAxHARBjuMUnUmSw2SeUVR8vtNfU4dgKYufUAAS1OLaCjlEcMr+aAKIGWJbCAvJPHEPUtz6SragAIO84iK2UAyL/u7wA0NNDAhGVZ/H8TTFNWQ2WtTAsd1KjIQ1rO6xZEme4yDORBfVCfWA0nZjI0Z5MiMUwpzDPL88fACQNsKyFMWd5KPztWFZ+jPcoeJQ9hqyhdBHchfRdQWYyRqcNlcT34UHl0wEyA6+JoOUL4MHll0e6BoYrh0kQUIAmoywNZtTLsjkkqMyHlxd/gNbZYMIIhayBYNWtd9cOQtsQzlZeVfhhsYXo13tIlqLYeTd7RS2MtRyASbT2295iKQeAMTQHsZSCA5P1+LGWBsVeDETNb2Gs5fxmtoI7FfSb/grujCSDHZ2pHM3tHLGU+oYJgJwOyFaS2Z2EiSD9ewlCOXuIqfIeZKp8uA3nfaQqa2lQbMWQWRFQdzWAspQVJwAdBAexlMLRwGbrUzxbgQbnRCaiNI+IzAh5CaHkJYQUnGTFo7897na48FEcZwArCDOgllJTMgkqs+AWm2zjjiWOwGylUefQtwZ3tCeyOiBLSVkEUNo5iKWUHAN0KRzEVorBFbOJEs1bZjNCgnIz/9qvhpgGB0AQQKvUwgDI+RZGzrcQchoPLfaKekhAooDm9xM4KHnMhQucvAbOVl4WP26uLiDKfA/JVlQR3aEKs0cHSoBubopnK7BxyWMvrYdkKaqISO8Qbl4BbKoNoGxlQawLaB8HEkopDwjg0EGDYi/m8uUrEDkcx17QFYicKxgxLyFGBh2OrSCIHQKYPQF2/xcFB4DebgAFIYtt4pbHqIJYshUhQojMstsIyngtFoCwKqJTMRhhHZalsM49oLWuAZStrCiB0dTiWAqSPViirEj58RKpJJjtQqANQgrjBwVAK9pHghEFUOf6SCCiSoDl8D6SxnFga0fVZFRre3DW9igKkeDBnTjhd+PqHXN0pBdrUrSNscXqUidwDhdUNN9Tv8WPRE9USB53MlA/S+AiGeVjmqWPNqv+swnoQz+B46lUJ+zR1DrRFLOKUvZqWVbajdd6thTDwkom0/kkqqI7YMlDWFjJtFaQFpIuQ1iNEQSyp9Aw0uvThiBSOygoaXZ7awNpUMdgBxdDTa/xChROEIGFphV+qErodmAZ3k0SHFQyOYWbpAA3ccvwMEkgwIXFSl9PbYsEI8z2VGpPGdzpU3451HpDpScOcE+lvfLISw6IvgEakMDod6Aa0iIBCauKYwDTeXZQMNLgBv7AI/w7FB+BlHVQTma9Dp/eKvF+L339bS7uY1nh5C7C9zYXX6/f//TT+y+20/caxf9yc6PuxadOu9clw6tRvCGYZWmrwdSLmUQVQPnvJQ9KVQP2ZIu/7quIZRRHZPjix2gru5MtiktiMX84ZhWLn+Sqr9erVU5hRlN3qfU5sMU60U+r1xPvDXV4Azjj2/4dymLh0xelWPzWfsBK9NXoNCCKUmEO5UX2Gw4qrwngzWOgXOw1sIHgvy8gBMeyyhIfhXeLQMNgC3jRpbjYNUD896U0HarLi+VUNSEWULYJvny9DNMFWcApcVpmhfil0QaoF2YBqXlOeQBFg7zxDlmCPdLgZkV0LL2fs8C/Qbn38182/l9R8sK7+dn/6ebjjfeZ871Fxw1/rMTro0qTQepMdYDlHwFLyqqo7vfL6kG1rC4BDYNJyuoSEP9dWlYXU9WEkJfVJZguiEJZXQLqhVlS1DyMPLcA1uoaBVQp/wcn5V/FNHUxBeUfAS9JiP09qioyQS3uooDMUjH7h663F0m90FPXzD1OcYEqHNL95+KI2ZdxlN6yb3YoLvGICD+wuUn4maj44x4Ht2Q+F976L85fnm/kz7h/5w3i93D5nId+PVsCRlJEUWyNrEDRH0g0KxTeO2Zh77oeU/xChxTvf/xydfnxp8uN96Fx3qOFTRqpJufZeIV89lFJsrQCAIqzPQAKPVFamJqMg7EHW/UQpqVsu4dEA5JUVii49eLYAG/6hrupld9+vP5w7b2l41qzYqj+3LepRA7M7tba4PDWzmtbu6iygcNJWNx5YYLoPxY4SRSGMWYm3MfRliCGQFB2KTOvMR0OTY8+AG1KuorCdUg6LCjr29iNF1QyVivzBKKkRllZFRiZYKm98G4uMCC/0lWZuN7oSnFaP0HNL++VxzzPioq3BivRkGYWl1i3+9Nn088N2VIuFFz73DNEWQErdNHorXK7dim9S64gKlee3eOiXcWxApwpN/SqQ9MmmMMXiHxH/hvFPm2g7MahI7DeuES3DEohI4zx64vLzcsX0Mj3yfZYQoP+fo/uoGwQHKLcw7vi6rL+78P+8gFabxmFpNuKb6Fw4+M+InNY9Jy0pfxALpiNRditZTawLOwzbSD9QQVnwz1XTMWOtMPVeM5t24Bgh41Th01GBLa9z9zWjAmu4qq75aSSjCzj4IAiq+Ft05HU6QZBijHO2aTZTX/E2w7umM4g6yeKSeAYPQrUJigosnd4R6sdHZ63a0/tsscPF5cXP24uLl98+Hh1qRr7+hf/z59++PLO/+sPH9+z1Si2801++f/+85hV/+PPX969uLjY/FB/0kb98v5fBaBEqR7ezwTr33748p6jvnv/4w+//nLjf/nR//MPf33nXxKJhlDXv37+/OnLzbW/adBsgYxE/fi/P/k/fnn/vwbGunpNIC7UUVTycvP64s/AeXmljff208fPn/76/q83/tsfbn745dNP/ucv76/JZ1WMj39+/+7ml2sC9NcfP/zk//jhl1F64+p/9OYZzRr2H3XxP1//4L/98u+fbz4tUg2eTNGkIub48sOHX/xfPvzZ/0gK9YfPXz7dfHr76ZemRA3YdMoCg/31hvzn8w+N/J/f//CO9iNTW/W6eaSfii83N/6v1+/9H64/GuptDx341+/f3nz49FdBWesC6Ra5D8Qa7z58+uE9qZ/v/9evH0hx8z/+cP2XD3/9aQTCZ3w/1uv7eouhdCxD/q/57LcjMn8fBH6BY4xKfI4gGNu1zoaz+Y0d0SyyOCZDNGf8E9JDVlZQdILZKeejf/tvP15dUQJz4NHok16a2eO0nuvTwWctvP1skqzWCdi4GxcGUwqUqARKMzJ4GgWkY7NPOa8R9MMHtvvUfnt+DM7b8RurdRn7finYeZAfBxWUDCkr/PA8uRovgTlh343Yd/ndy+dlvgp1nKHKR9toIIAu1Biw09Ekyb9imbwJdc4GovRFrhAP2OudRNfseYHb1bXpMRka6ZeorFrSRhzdGyX1pos92Uv1OkLdJND9uWQrTUMb7Ekmgu3/SlJQh+H/XAdFlFeDIvAv7aGEtjWjIen27Hm8QtHcHdOAbVCRMlrVSx2rF9AQVQiUXyNjUpSSwR/tT06R8iyJKn9XkD7Az7MorXjEdUWk9N5FgPNTZT/hL6oqWjnjmxMdH1HOuuL10x3QhwPTkPVA/R75D39YgfvhYYb9v//3zXgh0gH/PSrSKN2X5yiOT2D6lp5dODqlgByHKK2iYDgsEpwncpoJZHDC/OeWp5BBQyTR73z3ut95R7+r0SfoFrMeExXJOZ1iVKjY42rMPxNsMiZ+npBvvtccGVtqqA7HZDtSwb9zTz4elj9PyDff88H583DzahURwgE6kUK/f06+/155sD6h6No9qZou6FwD/byswu9VW+kF/DzXEEMPjc+12bUg5YYbWJKo+36+S7Pn9bcnETQznmGy+r+tV5aa4YY/NxckjU6i2NoC2mslWTqWanolfzw0eP5v7Jt1DeRWjZFdpmOW5//GvzuRbZwp0rHP7DDi+Sfrmq5rGZdadGwyP7N+vqO/Pe9+W9dAqwnTsdbyWsjzXfP7yay2ukCt+re8lvF8RwM8ZwGetwFWrpbrS9Sx4NNY4wS09xNN0Ozi83zIp5oU8YLXTLD5VWjzxWdLRWz5dbL4+pxMO3FQfk9/PWd/rqGlHQvXn/0E5UNV/5vjff3m+UeUf/8v/+XTrzeff73x33348l+9f/kvn798+p/v397QQxz/9ZxFVtBcb3SeR6Rk8J2AsVx+xD/LhyMJtruZ7C836OLyYkePD0XJ5PiQnZ2iMtAq7M//LX72/Pk+mOl+1KKTGRodVz4v7h8Izp4+aT/OfZjmzD65klIqjT++DmCWLrqFv27C9IQSWef1+UVWysvo6rKWG1bn9SHGkHk5ZHu15/v0eN7rRegD5uP09ABHoetA5zTB51l1wEVMkrdungr9MSyE3yW4LIkNnsc43VeH78cHb1ybmq6Z6Bi7H/7/dnNrDCy0q+AD+dDCPb+PqsNzNvxatx7ynlFSMHThgqgIjjEqQpzjNMRp8Gi2A/N0UpSSNjicDGPU90/MKq6427bB+ifImi5s0/7E4S5Ge5FvoLXHGlamV2x9+ylfMd3fNc4F2KdvvvvTQxJT3PoSC0HenF8w9aTMZNTRP/nq15sfn7/+evanGqAZ3rZn3o7BeZKFR9J+lrg65uch3qFjXF3jqmK7ktTbwDk7iUfikNg5LqrH64D8+z3zXFEPlj13gt6y06Dc+cFnUsX/zDJPTVffmDmJyzL+usL5H4kpB59XMq9hOhza9xhwTQYmHTvq4jNYUWUYBz0vY7azV837BBu5CTkPiqA5Wx0UtUruhLltFL+KnIQIxiYSt1QrFASUo+DW31Zv6wS5tf3Ajuzqerg9t7OgGPNghinKDxUXK22aPUG2nT07u/7w8fMvH95+uPl3//rm13cfPvmfv3z6/P7LzYf312dvzv7+9Yza/evZm6/k768EH91h0hxkwe2/oiKiDwGU9Os39D80AP1/pDvIIxIqvP0lC+q9Bf7Dm+aPkaOZ5utnzR/0ntqnfBpvZjWB//qP+j8E5uxd3UhrCjejbVUbp7sR/g+SIzUIPetVkgz4j7/TSLxkECBaMp615Z1lPU3izMIYCZkV0T5KUdwGZd/yekq+2DyjutOK9K3k0/M/fLvZvP728uLbfzzTY+7VGW3WzYvXf3i9efmHl69MWQ8GrK82l6/+8OLq8uU//nb2j/8ftg+LiQ===END_SIMPLICITY_STUDIO_METADATA
# END OF METADATA