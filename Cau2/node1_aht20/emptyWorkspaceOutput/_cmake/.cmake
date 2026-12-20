set(SDK_PATH "/home/artorius/SimplicityStudio/SDKs/gecko_sdk")
set(COPIED_SDK_PATH "gecko_sdk_4.5.1")
set(PKG_PATH "/home/artorius/.silabs/slt/installs")

add_library(slc_ OBJECT
    "${SDK_PATH}/app/common/util/app_log/app_log.c"
    "${SDK_PATH}/app/common/util/app_timer/app_timer.c"
    "${SDK_PATH}/hardware/board/src/sl_board_control_stub.c"
    "${SDK_PATH}/hardware/board/src/sl_board_init.c"
    "${SDK_PATH}/hardware/driver/memlcd/src/memlcd_usart/sl_memlcd_spi.c"
    "${SDK_PATH}/hardware/driver/memlcd/src/sl_memlcd.c"
    "${SDK_PATH}/hardware/driver/memlcd/src/sl_memlcd_display.c"
    "${SDK_PATH}/platform/common/src/sl_assert.c"
    "${SDK_PATH}/platform/common/src/sl_slist.c"
    "${SDK_PATH}/platform/common/src/sl_string.c"
    "${SDK_PATH}/platform/common/src/sl_syscalls.c"
    "${SDK_PATH}/platform/common/toolchain/src/sl_memory.c"
    "${SDK_PATH}/platform/Device/SiliconLabs/EFR32MG21/Source/startup_efr32mg21.c"
    "${SDK_PATH}/platform/Device/SiliconLabs/EFR32MG21/Source/system_efr32mg21.c"
    "${SDK_PATH}/platform/driver/i2cspm/src/sl_i2cspm.c"
    "${SDK_PATH}/platform/emdrv/dmadrv/src/dmadrv.c"
    "${SDK_PATH}/platform/emlib/src/em_burtc.c"
    "${SDK_PATH}/platform/emlib/src/em_cmu.c"
    "${SDK_PATH}/platform/emlib/src/em_core.c"
    "${SDK_PATH}/platform/emlib/src/em_emu.c"
    "${SDK_PATH}/platform/emlib/src/em_gpio.c"
    "${SDK_PATH}/platform/emlib/src/em_i2c.c"
    "${SDK_PATH}/platform/emlib/src/em_ldma.c"
    "${SDK_PATH}/platform/emlib/src/em_msc.c"
    "${SDK_PATH}/platform/emlib/src/em_rtcc.c"
    "${SDK_PATH}/platform/emlib/src/em_system.c"
    "${SDK_PATH}/platform/emlib/src/em_timer.c"
    "${SDK_PATH}/platform/emlib/src/em_usart.c"
    "${SDK_PATH}/platform/middleware/glib/dmd/display/dmd_memlcd.c"
    "${SDK_PATH}/platform/middleware/glib/fonts/glib_font_narrow_6x8.c"
    "${SDK_PATH}/platform/middleware/glib/fonts/glib_font_normal_8x8.c"
    "${SDK_PATH}/platform/middleware/glib/fonts/glib_font_number_16x20.c"
    "${SDK_PATH}/platform/middleware/glib/glib/bmp.c"
    "${SDK_PATH}/platform/middleware/glib/glib/glib.c"
    "${SDK_PATH}/platform/middleware/glib/glib/glib_bitmap.c"
    "${SDK_PATH}/platform/middleware/glib/glib/glib_circle.c"
    "${SDK_PATH}/platform/middleware/glib/glib/glib_line.c"
    "${SDK_PATH}/platform/middleware/glib/glib/glib_polygon.c"
    "${SDK_PATH}/platform/middleware/glib/glib/glib_rectangle.c"
    "${SDK_PATH}/platform/middleware/glib/glib/glib_string.c"
    "${SDK_PATH}/platform/service/iostream/src/sl_iostream.c"
    "${SDK_PATH}/platform/service/iostream/src/sl_iostream_retarget_stdio.c"
    "${SDK_PATH}/platform/service/iostream/src/sl_iostream_stdlib_config.c"
    "${SDK_PATH}/platform/service/iostream/src/sl_iostream_uart.c"
    "${SDK_PATH}/platform/service/iostream/src/sl_iostream_usart.c"
    "${SDK_PATH}/platform/service/power_manager/src/sl_power_manager.c"
    "${SDK_PATH}/platform/service/power_manager/src/sl_power_manager_debug.c"
    "${SDK_PATH}/platform/service/power_manager/src/sl_power_manager_hal_s2.c"
    "${SDK_PATH}/platform/service/sleeptimer/src/sl_sleeptimer.c"
    "${SDK_PATH}/platform/service/sleeptimer/src/sl_sleeptimer_hal_burtc.c"
    "${SDK_PATH}/platform/service/sleeptimer/src/sl_sleeptimer_hal_prortc.c"
    "${SDK_PATH}/platform/service/sleeptimer/src/sl_sleeptimer_hal_rtcc.c"
    "${SDK_PATH}/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.c"
    "${SDK_PATH}/platform/service/udelay/src/sl_udelay.c"
    "${SDK_PATH}/platform/service/udelay/src/sl_udelay_armv6m_gcc.S"
    "../autogen/sl_board_default_init.c"
    "../autogen/sl_i2cspm_init.c"
    "../autogen/sl_iostream_handles.c"
    "../autogen/sl_iostream_init_usart_instances.c"
    "../autogen/sl_power_manager_handler.c"
)

target_include_directories(slc_ PUBLIC
   "../config"
   "../autogen"
    "${SDK_PATH}/platform/Device/SiliconLabs/EFR32MG21/Include"
    "${SDK_PATH}/app/common/util/app_log"
    "${SDK_PATH}/app/common/util/app_timer"
    "${SDK_PATH}/platform/common/inc"
    "${SDK_PATH}/hardware/board/inc"
    "${SDK_PATH}/platform/CMSIS/Core/Include"
    "${SDK_PATH}/platform/emdrv/dmadrv/inc"
    "${SDK_PATH}/platform/middleware/glib/dmd"
    "${SDK_PATH}/platform/middleware/glib"
    "${SDK_PATH}/platform/emdrv/common/inc"
    "${SDK_PATH}/platform/emlib/inc"
    "${SDK_PATH}/platform/middleware/glib/glib"
    "${SDK_PATH}/platform/driver/i2cspm/inc"
    "${SDK_PATH}/platform/service/iostream/inc"
    "${SDK_PATH}/hardware/driver/memlcd/src/ls013b7dh03"
    "${SDK_PATH}/hardware/driver/memlcd/inc"
    "${SDK_PATH}/hardware/driver/memlcd/inc/memlcd_usart"
    "${SDK_PATH}/platform/service/power_manager/inc"
    "${SDK_PATH}/platform/common/toolchain/inc"
    "${SDK_PATH}/platform/service/sleeptimer/inc"
    "${SDK_PATH}/platform/service/udelay/inc"
)

target_compile_definitions(slc_ PUBLIC
    "EFR32MG21A020F1024IM32=1"
    "SL_COMPONENT_CATALOG_PRESENT=1"
)

target_link_libraries(slc_ PUBLIC
    "-Wl,--start-group"
    "gcc"
    "c"
    "m"
    "nosys"
    "-Wl,--end-group"
)
target_compile_options(slc_ PUBLIC
    $<$<COMPILE_LANGUAGE:C>:-mcpu=cortex-m33>
    $<$<COMPILE_LANGUAGE:C>:-mthumb>
    $<$<COMPILE_LANGUAGE:C>:-mfpu=fpv5-sp-d16>
    $<$<COMPILE_LANGUAGE:C>:-mfloat-abi=hard>
    $<$<COMPILE_LANGUAGE:C>:-mcmse>
    $<$<COMPILE_LANGUAGE:C>:-Wall>
    $<$<COMPILE_LANGUAGE:C>:-Wextra>
    $<$<COMPILE_LANGUAGE:C>:-Os>
    $<$<COMPILE_LANGUAGE:C>:-fdata-sections>
    $<$<COMPILE_LANGUAGE:C>:-ffunction-sections>
    $<$<COMPILE_LANGUAGE:C>:-fomit-frame-pointer>
    "$<$<COMPILE_LANGUAGE:C>:SHELL:-imacros sl_gcc_preinclude.h>"
    $<$<COMPILE_LANGUAGE:C>:--specs=nano.specs>
    $<$<COMPILE_LANGUAGE:C>:-g>
    $<$<COMPILE_LANGUAGE:CXX>:-mcpu=cortex-m33>
    $<$<COMPILE_LANGUAGE:CXX>:-mthumb>
    $<$<COMPILE_LANGUAGE:CXX>:-mfpu=fpv5-sp-d16>
    $<$<COMPILE_LANGUAGE:CXX>:-mfloat-abi=hard>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-rtti>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-exceptions>
    $<$<COMPILE_LANGUAGE:CXX>:-mcmse>
    $<$<COMPILE_LANGUAGE:CXX>:-Wall>
    $<$<COMPILE_LANGUAGE:CXX>:-Wextra>
    $<$<COMPILE_LANGUAGE:CXX>:-Os>
    $<$<COMPILE_LANGUAGE:CXX>:-fdata-sections>
    $<$<COMPILE_LANGUAGE:CXX>:-ffunction-sections>
    $<$<COMPILE_LANGUAGE:CXX>:-fomit-frame-pointer>
    "$<$<COMPILE_LANGUAGE:CXX>:SHELL:-imacros sl_gcc_preinclude.h>"
    $<$<COMPILE_LANGUAGE:CXX>:--specs=nano.specs>
    $<$<COMPILE_LANGUAGE:CXX>:-g>
    $<$<COMPILE_LANGUAGE:ASM>:-mcpu=cortex-m33>
    $<$<COMPILE_LANGUAGE:ASM>:-mthumb>
    $<$<COMPILE_LANGUAGE:ASM>:-mfpu=fpv5-sp-d16>
    $<$<COMPILE_LANGUAGE:ASM>:-mfloat-abi=hard>
    "$<$<COMPILE_LANGUAGE:ASM>:SHELL:-imacros sl_gcc_preinclude.h>"
    "$<$<COMPILE_LANGUAGE:ASM>:SHELL:-x assembler-with-cpp>"
)

set(post_build_command )
set_property(TARGET slc_ PROPERTY C_STANDARD 99)
set_property(TARGET slc_ PROPERTY CXX_STANDARD 11)
set_property(TARGET slc_ PROPERTY CXX_EXTENSIONS OFF)

target_link_options(slc_ INTERFACE
    -mcpu=cortex-m33
    -mthumb
    -mfpu=fpv5-sp-d16
    -mfloat-abi=hard
    -T${CMAKE_CURRENT_LIST_DIR}/../autogen/linkerfile.ld
    --specs=nano.specs
    "SHELL:-Xlinker -Map=$<TARGET_FILE_DIR:>/.map"
    -Wl,--gc-sections
    -Wl,--no-warn-rwx-segments
)

# BEGIN_SIMPLICITY_STUDIO_METADATA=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END_SIMPLICITY_STUDIO_METADATA
