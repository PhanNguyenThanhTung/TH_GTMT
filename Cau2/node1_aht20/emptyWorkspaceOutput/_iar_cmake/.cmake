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
    "${SDK_PATH}/platform/service/udelay/src/sl_udelay_armv6m_iar.s"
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
)
target_compile_options(slc_ PUBLIC
    $<$<COMPILE_LANGUAGE:C>:--cmse>
    $<$<COMPILE_LANGUAGE:C>:--cpu=Cortex-M33.no_dsp>
    $<$<COMPILE_LANGUAGE:C>:--cpu_mode=thumb>
    $<$<COMPILE_LANGUAGE:C>:--fpu=VFPv5_sp>
    $<$<COMPILE_LANGUAGE:C>:--endian=little>
    $<$<COMPILE_LANGUAGE:C>:--cmse>
    $<$<COMPILE_LANGUAGE:C>:-Ohz>
    $<$<COMPILE_LANGUAGE:C>:--use_c++_inline>
    $<$<COMPILE_LANGUAGE:C>:-e>
    $<$<COMPILE_LANGUAGE:CXX>:--cmse>
    $<$<COMPILE_LANGUAGE:CXX>:--cpu=Cortex-M33.no_dsp>
    $<$<COMPILE_LANGUAGE:CXX>:--cpu_mode=thumb>
    $<$<COMPILE_LANGUAGE:CXX>:--fpu=VFPv5_sp>
    $<$<COMPILE_LANGUAGE:CXX>:--endian=little>
    $<$<COMPILE_LANGUAGE:CXX>:--cmse>
    $<$<COMPILE_LANGUAGE:CXX>:-Ohz>
    $<$<COMPILE_LANGUAGE:CXX>:--use_c++_inline>
    $<$<COMPILE_LANGUAGE:CXX>:-e>
    $<$<COMPILE_LANGUAGE:ASM>:--cpu=Cortex-M33.no_dsp>
    $<$<COMPILE_LANGUAGE:ASM>:--cpu_mode=thumb>
    $<$<COMPILE_LANGUAGE:ASM>:--fpu=VFPv5_sp>
    $<$<COMPILE_LANGUAGE:ASM>:--endian=little>
)

set(post_build_command )

target_link_options(slc_ INTERFACE
    --config ${CMAKE_CURRENT_LIST_DIR}/../autogen/linkerfile.icf
    --map "$<TARGET_FILE_DIR:>/.map"
)

# BEGIN_SIMPLICITY_STUDIO_METADATA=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END_SIMPLICITY_STUDIO_METADATA
