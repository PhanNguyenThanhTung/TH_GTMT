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

$(OUTPUT_DIR)/project/mpu6050.o: mpu6050.c
	@$(POSIX_TOOL_PATH)echo 'Building mpu6050.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ mpu6050.c
CDEPS += $(OUTPUT_DIR)/project/mpu6050.d
OBJS += $(OUTPUT_DIR)/project/mpu6050.o

$(OUTPUT_DIR)/project/sl_gatt_service_device_information.o: sl_gatt_service_device_information.c
	@$(POSIX_TOOL_PATH)echo 'Building sl_gatt_service_device_information.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ sl_gatt_service_device_information.c
CDEPS += $(OUTPUT_DIR)/project/sl_gatt_service_device_information.d
OBJS += $(OUTPUT_DIR)/project/sl_gatt_service_device_information.o

# Automatically-generated Simplicity Studio Metadata
# Please do not edit or delete these lines!
# SIMPLICITY_STUDIO_METADATA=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=END_SIMPLICITY_STUDIO_METADATA
# END OF METADATA