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
    "${SDK_PATH}/platform/service/udelay/src/sl_udelay_armv6m_iar.s"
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
