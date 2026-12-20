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

$(OUTPUT_DIR)/project/_/common/i2c.o: ../common/i2c.c
	@$(POSIX_TOOL_PATH)echo 'Building ../common/i2c.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ ../common/i2c.c
CDEPS += $(OUTPUT_DIR)/project/_/common/i2c.d
OBJS += $(OUTPUT_DIR)/project/_/common/i2c.o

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