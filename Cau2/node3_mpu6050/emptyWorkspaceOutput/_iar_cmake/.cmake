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

# BEGIN_SIMPLICITY_STUDIO_METADATA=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=END_SIMPLICITY_STUDIO_METADATA
