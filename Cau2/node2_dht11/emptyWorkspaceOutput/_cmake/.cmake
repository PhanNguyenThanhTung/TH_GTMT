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
    "${SDK_PATH}/platform/emdrv/dmadrv/src/dmadrv.c"
    "${SDK_PATH}/platform/emlib/src/em_burtc.c"
    "${SDK_PATH}/platform/emlib/src/em_cmu.c"
    "${SDK_PATH}/platform/emlib/src/em_core.c"
    "${SDK_PATH}/platform/emlib/src/em_emu.c"
    "${SDK_PATH}/platform/emlib/src/em_gpio.c"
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
    "${SDK_PATH}/platform/service/iostream/inc"
    "${SDK_PATH}/hardware/driver/memlcd/src/ls013b7dh06"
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

# BEGIN_SIMPLICITY_STUDIO_METADATA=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=END_SIMPLICITY_STUDIO_METADATA
