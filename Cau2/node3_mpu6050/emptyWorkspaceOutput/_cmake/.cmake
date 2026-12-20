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

# BEGIN_SIMPLICITY_STUDIO_METADATA=eJztXWtz3biR/SuuW/mQbHwv9ZiHo7JnaiJrJkqskcqSM5uKUiyKhK645qv4sKVMzX9fkARIgARJAGyQ8m4yKcki0X0O3iCA7v51c/X+8q9npzf2+8vLm83J5tfbzfuzdz/cnP/9zGZf3W5Obje73e3mt83LRub68sP707NrLPb6+8cwePEJpZkfR29uN4e7g9vNCxS5sedHe/zgw82P21e3m++/u41eJ2n8P8jNX+DfCUrzp2sX/8ZpyPPbDU704sXr+zjwUPoicsLypRtH9/6evCvf+gGi77LADlEYp092nWr3gMGL1MevymQn1kMcIstJ8zj1i8z6S+zaN05i/eVvh/bPTviVdfMX+6ebixvrqiZgnTrFkRXFHjq2w6T45uDrAwuFSf70S5x+zBLHRZdFnhS5VaNZInhrgKcfZ3mKnNAuMszH/uTG4Wqkx7kIc+CFjpd+WodxD1vIEIWBf4cTpcj20F2xX4frCAshaydJ7CBeiWwffKj1JvFnlNqhEzl7/HutdjvEYoh1FiCU5H64ImUhhSG+eDAJXI/0yhVHNBEJIed93dhXINpBHirRu9hJvTJdnsbBakU6xGJwrjhysyS0/ShbrxmIOdSMX1v1FC2arp0ij/coYuZr7vUuC1w7y50cNSk6+d+5qUsR8T+XyTdhbbX0rB6PprbY3A81OQ/dO0WQ4/Lz893CmRgkIWxv72/O7NM4TOIIRXm2VEOjXPvoQ53Cpals18kdPG0tTXWIw2QvXqUFdNAlhhonctHi9T9AYXIV/eBEXrAOXQEFabortAMBhUm6ZatZt00MM5EjXy9fWsEVC36Ij15G1q4LAR+5j4a6/aUr1MQgDyHxwI8+orR8sgu8Zbl2oMVLbhTtyP6Jj7Jl+XWxp1eDe+R+jO3M+2h/tft6dzi0KkwCJ7+P05BbE3Ip3qJPvsuuGXsprv3Ax8u1d85dxiXrJTz78f3x0cVPR4edZH2NcZF2MAXr1ewpy1Foo/v0+CjcHx1ONPBrP0wwUT9/us4Lz4+t67d/y6ymnCxaFFadY4vJltUwt2pqlgjbmqCbYypFshJfEXiXcGd9PVA555EbFN5k7TRIzsHRwf3hwdFXfnh8NDGKwuSZMLSGKUxUVSNoO26YrMO5gZbnOjlJGaPKT0eTTO+Ke3clqhRagWvqhKuRJdgqbPP1ipZgS7N1w2IlrgRZmqmH1Uf38UpsGXR5xqGD5TI39RPMbi3iPRLy/JMgWIs1gZbmilZrx0ixHd9nqbtWK26wpdnuEzddazRrsBXY+msVLYVW4oo/z9J8RcINvjTrh/v1Wm+DrcD2cT2yj2pc/aO1+hlBlmfqeKtRJdDyXF3HfUBrsW3ApfkGeL5eiS2FVuL6eOestbJh4ZU5l+dDfrTa55qIhnweUHWovhb1Fl2e8YqzRqA8awTrzRqB6qwRfNp7a3El0NJcw2ytaYMgSzNN0rUGBoKswtTO/H3kBCsyZhlIM09zd63mQKGluWYodPzgLn5ciTCHL896tW/iTPGbOHvK3PupSw3GyDbg0nzXnH/VZ99izem3UJ9/q2PWtehSbGm2n73J6zimyFLoKa5htX3pLvwZxKJOHcx1z/KWJCoClzqXEzzsPeo/6N7wD8M4Gjvb9SO3d6bL3zVw8jj0webSmpGFYS1OtzXKAUUF2BENz4BqHsd3sgzBDRqdMmh0j3OopcxwaHWPc8jy1I/AxiOeQ6t7gkPgZ4aqolE9VQpOXoAtiLulQHVbYx2/14+zdLIf1+0M6E4CYY1hLU63VPsxwqHVPcEBL8icIJi6uKbLgtEu047NkKCq1dpQHseB++D40fgtn35TG7IdA85dw4/ms0WxpqZOiYlv0AIuRXsffORtM0N6fg+st0oQl/EitGT47F0Xf64jv174mObVR5tsA8rLp9OL6/PrsdXTaZx270lJXqbiCs8NMz+rrsD7AdyXX8XeKik2i9E+0Gil1smJCapxWgzOKKv835XBD3oEWwUIKPEgEqW0h9tvGiyhvXhjiWdTGki64fGxSTYsxiibMClsJw0/vTLIhsOAHwRQ6KWfxgaB2oh25pxZK4GaMCvOxLq3mixb9QZmSqIcqIY57uVg36pXr1yZL2L1DCM3hpvg6vwyXwGNdvi2HPqeF6DPTjp637u0AB0vIS/0pq54e36Gs/g0dYsYayJ2sVBtv81jZcqKm49nETIWjyZ9PZrnC1XxQqKh4NBLppMK6qzD/C5MTBVx9YPoH50OyoRGSVCASRb2nZ+HjtkS6eBMc3L91A2QeU4tzjSnwI8WYERRpvkkcfC0x6tE45QYoGlWKXJzJ9ovUXkc1DQz2C2XYVpD2y+CUcjQ+NmMQlOL0mqQMEmCAkj0+DiAu7s90uEpjPrEco+/grpmX6KclOnsyEnT+LP9zeMrUw2uomMNIU4XeC2ENTuB/WpBmhyiLM0ivEOpffjN49HBYkQ7mFINhj8NzJ8SuJtvXb6s/pH9VTwMVB4mTNFg9Y/RSMKyVI2xaNWP7vROf+J2V49qpwu4UmrbILDP1zJ35Xcrq3mknHGy0uDHBDzROwEep2AzP49OFI/DI0N5RzJ5r0wTTKBTxePw5fVyE+hE7zh4danZBDpVPA5fXjw0gU70joNX19xMoFPF4/D1vQojBFrV4xTqu1ImGDSaxwnU14lMEGg0q50gTtwmaUZzsK2zknK1ZxYOWaeK5gkT8EKDUwF4dfrigC0JuhwY9aPHz75tqix43ePlAXuvhisLqWs1VbMBW6t2muPUGrWa3iHv9PBtQeZKTznaOuF9EZnpkozucRLAR4wcicFjReEizkxVpKL9fAG8vUcRSuFu2/VosADTa0oTLIQGzcI1pQl0sR2taE1pAl1oCilcU5pAF1vgidaUJtCFRjICcJPzI69eYnlrZFAUmocIlreANgscgSGLhIEVtiEKRLUMBaOjYh9CZtFvgsmA6YV40W+CgNA6QXkzyUt9POWO3jmv3FLOv2RY64H6/ql5W7VSesOwhTBzw5DoB6pNPgvkolwLAX+fAC+xp5zHUR+HANVNNEFVOCFvUb1NnTM4U3ceGw+OKcqddI9yO8s9uP2wKYoCWGnGWILx9L0U4R6qNN8CcK9jkiYFk2cHuRUzTU+0PQM4KtEeADQu9fJDhyYGR7PdLsSwj6rWbpeiWQhmcAE7f1F6AjTFfrVY8YntM7VuGnK+cefPfpw66IGGU05Hmx7iVKXx3oCrIC3LE21x1eg+OIGdHa3AtwWe7LS8YIJXe04OtmU1RnkE2swMxLc9ozkkY0APUae1L060xVVrPEswFUACDKtt2J/5Y2qrC7rft5pbmzwWa6pxMcGNyvEB8qxVhiIHqsg1SWPAqyDSbFtYRb6gN1ek6Q7caplku3hr5VEnRxleEHqY6REVAZqZkZj+ay5TjR06i6VQ5sapdcEABvTCQ307EY3BvNYD3TVqrbRbtBhT3bZOWdmlfRNWhnvX5ol14Mx0BFIGwC2NZId0gBZj9p5lL6YYH1MtSYYjY0x7TylyPxhvuSQQ5HipkkQz2y7WQs3ISl40BqXFaB9ttTTdvJqdYiGxsjZLhAdQ7yOlsGj9KShNiMlalI16ROYQJmsWYn6Q4SJRv1kJgwwzEuAYHksenNTrmFZ2UlSxA2fcs27CD0pEvpsqOcrWqjTSeYRXP+7AhI+9meXFXNO+MUpdGNB7iV2UmY2ykw8yp/UQZEq3qglzbKh6wwe+tcmtzhKPSxJkB4fHd996DwfHk6Gjmmi7xPQXqhDJEWutvGqiDCtLCCttZiwos3pHWj63WeJDdcJ+TllKVg9Tx5q6UWKONAch4VKHrTzzpFgoqOU6UDMy0mHK0WekGan0FmEzMkaag4BdSPB/1CeMRerkfhzRDL6tww3jzAXOHQq4J9VIflrdavPv/ABnrv502WU+Tpztqve7KI7QycEO/4dFElwiXYnQLXb483FXOarcVZ4qxeHVsHzjjKmrBL/D5ThCBr/dZbnj4p9FgtKTKnbhzt4e/unVtwffHn51+E0byJDGFcLl8N1ri/2rLjWupPCz11ZSR1/E/9683FyfX1y9Oz89v/mHfX3z4e35pX1x+fbDu7Przcnmn7/ixVjhB7kfnT1WXmSy283JP//18naTojD+hPBkdXLvBBl62SSsA+1V6cosVdG8yYcEcyz8snlXuy0RvqpuXdX3cav9e2GiThz29sVI2HMukTjOOJ+EO/i0P+GaGko6ELy+m6Z0YTbwlj+4GEjEbOe1Kcp6CWOvCPDa+uR285rU88nFRfXwxWMYRNkJefrm9havxfM8ObGsz58/05aHs2ZlGQ3QuUNl6ZcpX5DqrcTytKgf+l71d+HuatxdhvIi2RXuaU1qt3fdKmHihZzkd7dV46zckpXXzjPc2fIcpbX+3X+VP60yUdNaaS6+q0qCsMH5LDX+9nJuQx2OBv6yfdmJjsq8yYYCnvNphNG7+SSdqNkDL5nYt50UgmDLEymGdfRDH48lFAQYVkne0z4YNPcZNfMbFJZbdOjLa+jdSLrPplAJxAXKHQ93ki+nZJv1UR1pWGaf8aW61IOSFL+JJyko2DbTlFTFFGxGCeQl9w0UJek3/rTY6IaLojgzzg+KqX4aqOniVuzyolKf9Grqxr+b1XRxn7OaouxHp0CFmgNRLQXEkaWWLGPPpyrPuq1UlOWcTCrK8r5Ex4Q1I0hDqmxWLFAaaUBmUJUkbDKszhyaJ7GBBtTIBAqG1NqL4gupnATbBVSJwMu1CV0LqLMJMAuq04enyURqBdTbxFMF1fkIrZLY5EJqJFFEIVU2oT4BlVJ7YGCVNGimAbVsPEtI9WhsVa6t1UD7D+DbP42zCKiSmHoDaiRxC2E1snEFATVT+25AlVyAPki94PNoa1sOqNRE7yxMdM/GfAhQJ43CBqeSO82BUc0GY5utTRQxTVtpvZNlZTmumSJhlE58+0op7RKd0DkU90tBpomXJi/TOgKSl6FR0eQlmtBZCiJNqCsVGRokTEKmF5xKXqaJoKQg0jhAVpBhokVJSEkEwdHR0ob40Zdm4hYpKelFchqTnvBvIC/a8+4wJjocoGFaShjGQlqMj9wxLiZ0fSYtIrX7IfJvJp1eYi9kxJedvJjUaCd0z6UkwDqMkRaU2LcQequSFpD4mBW6hJIWkFjaj3hckhZjHMfJy0isuwf8IKmIEL9FiiJazUVq3Sv24CMtIbmbPuTecVqm68VZWoI4XpZPT1wlSwsgRQDqj1hagLgQlk5Pnf5KCxA/vdLpqUWntEDrCVdaZOxoVSzRODMZkxhzwK4k17pMVxEbDiKkrCWc3G4Z83mvIjceK2GWppgNZzBLUyfegIouNuyQlpxieXIRhvQEdRGZMEJ68m3IH015GkFET5zG99GTZkLx6CngYuboqZD7vJPxdDRHvu+HaJa2QmK5IO80R0OLwDWQkhaBy7Y58gJ/arPU9bydzdJWSMyT8q7DZLTIeUqB0dS6MtHVJ3A4oq5qyPkRjKbWOxGQvtZ7kK7CEd8+MiqnvBdo6ei6GVBUInS5MlcH77YDRFvrswREnczyXt3lh5Y2kV8OGUVDbgAUZHuuGnRlO94Uns1F4uay/XX15xdyj/jZFN9ptUNIdFzhafHPWNj7TzEqFiMxCMFtEEvss/+Un2L5fakNsLW02GWBWx3iIWvnpm6zyk2flykLlV+qfP8ltD28entRGh6+/h7n/Pb2Bdl2fXO7OSwtMvETFLmxh3sSfvTh5sftq9vN9xgTgxJMnIQ6nRk1Sit1EfuXp2sX/y5dkRIVm0ojToD/T+yEW7V19XFpaEofV+Mtb2zL2/nht9UGN24LuBrqki0fVoZl5ZOqPdXFOKV83CYRDKlnngmmecS6Ewyjb3gKWQVDlpqQGEJDT0iAAYNVMIiOfS4k9SHzXtBuJrQO1kFo7dfbR+RGwpWTP+A/a4v8rLK5P6GDqEUHnFoXY71djsdmBkrerFF7qCQzoNRYKTafxUmaWawt5X7RT9Zk364XTPWQXS8kQMcq2IhqxhAXVL/A3tiofujyGbaGNgcjsKVeDgw4Z4N23GAgHbt8Hb26g3MzxC02Ogvto80P0V178f/bhSzaO9Iu486umrCsOyJ0402QdkCivog7mH5Airm3OyE6oKC57CslPsSi+mxW0CAeagTXjHtNKmOdqupeXu4PSGpERZesAZiK1MpTFXROxWokF9Pn1uPwBfwZZTR9u39mpfatjSHZNkrhWDYTPSBJlIFypCbRoCSpUkCWxMoamGbaBHwC45mbKM42nDgMT3JlEpRlG2UbhiNjXw7Kk9ELx7VntQ5LuacejjkxiYflS5SCsUQG2isCbq+N3T4oy0YrGM/GFwAoz0YrIE8fvjiZoNtwLBuXBeBUG81gfBtXCKBcG62APB9N0HyEZUmMXEBJtpHZgTgSHxCwJIlSOJaNWwlYno1aMKbUUAmUJ1UKypK6vwBnShWDs2W9ahhhzQLAsW+ddsCSbvXCcTUy/gfg439gYvwPoMd/6rEEliVRCsaSWEqCkiQ6wTgStyqgHIlOSI6soxZorqxuMM7UFBWULFUKxpLzKgNKldMMx9fA92gG/D3a2hTD0mzUgjE1M3vCz52FmcmzgJ89GzsoWKJMSHIYntSjEChNqnQuS9aTEARBVt/c4y2BXyIAiiK1Rk63pJJOJJp63b9USkMoqpze+nVcG4lT2+6djNZB0njNDLlVkin4Pip1l6SCSWX0EFsXL0r5bKT0UFvnKiqorZQeauvzSQW1ldJEpQ6tlECpkG5OqUcstZxSqXFUuf7f7YskLpt+G528AzDkrWtWa1FEbaU0URlHXkq4jNycdqoKS4VMtJjGuZfezRvZBjdUIK0rMakSGXFFJlUhCvOv7jQ3nlPG85pihoccuCmsPoZKfyaZuSz6fvH02PT1gLUJ4IVWFXZAdZ1VRinQ66TqV6I6ldQPJDFeQ1KxKLSbTC+yhCYZRoM2Fz5ahDIRXnxmiexl9rGmonzoc2DjdahzYKW1OXBxP5Q5cNLPdeioXE6qDh21+dwKM3zrD3O8NkYcaT7reb11E6qQP96/6FINbSD7Ut/8Joqu8csqU3Iif67PtYe2XqlUu2lppKhXE17ozbn6Tpzlzb0zzfvaG69XeZ99Ri+Pd/lPN8gRN4Gmhyrp9iHMHfG9p5Y71muf9rRMvfBpQFPRWdiMPz5NCoyGeUxaz366TFoN85hQJ3+6PKj8PBaMs0BdIoyKeVw4v4O6bDgl8/jIbo7JuEHUZnInY0Yy5rNz3qihB01FZ/ZV6kVTu6tSBaYnhspPq/7MMOR0Vi3f4w5s51WFwI/tTHKcLghyHde4M+l1tIE3oO45buOyWI03K6mxI876hVYDZiV1gFvH0oq4reCs3Xj1z/7ptR/UaRDrAH68dMRO4zXqo/UgrwBIJDThiAN6FTwiogeIlPOH5uSP+r9XwKMieoDEf74CHpHQg6Pu9xXwqIgeIHHfr4BHJPTgqHtQBTwqogfYRg9QgGyF9EAbv6UKmI2MHmTjUlkBspExcQKreX+GjQMkk5Vu7CD9UVoNUMHoVQjHRKRRQ2UEtQ7r2cgpssi8lF6eZW8LDUSR0gO9k7nJIgoppTv7yt1NGogWpTmktnGKFFAZKT1Y6YPKoVA/MxY4qgWcyu+sCwHZyEmKwKyo/gpLDVfBwHlghaWGp2JbK15hqeEpGEoOrLDU8FRs9MQrLDU8BRMbIZze3MILzljeKQ5ECiYlwuWdlK3DQNC1WWtKZVAiNAdUcyTqC89Z2KphK5ljDC1s1SAl7RWANzPq8J7K98wrF5HrXFNsY4+OF+5E4NJnfZeBi86qkk0aYqgRfq4n8yR+hHLDI34qV2p6TLSk8VqRibc0557mSNylecQECkF49gI6zaTZ0wfCspDaj5CONwXDSW6TRD5+1bMf+ZiQb4p5FgSNM9B6Z/Pq64NrvfPJFcp2k4L9GhhSAj2AfQqgqFRsTA3eHOQ8Kq8zN/bivskVrVwMuTmVPhBGDopeqxGOZBubDoxlq3JWtx6MeKdPdETpc5+pelETdUphKDgkdJsHpNdqhGtM8/gJlK08JLdhWtYZj/kYjnIlOxUJck6THAi5OJ8Ypw6QYRtjEohjqxCQpeTtEPU4nYAcAVshr2/W6NOPs6lJT6Tquc9cfJRY5YwLA9YC1cYMQl01K08BdTTUdYb/NoqrXFkOxYCdMwwIo8Hq0+koeu5drI3Bq5TlXgTf1Xdwh1/0YsckiXx8Ej0PN0XuB3o9ikT+069TomCwT+H31DiuZGmR9BYjp92bqI6h1jSFPfN7QheeFzXdY0so+RX3YDmPL1dEWa3nIE52Vk2Pz4MyDGbWd+aHSYC0eQg0fEGj2IOTeqMmoz2JKlThQjfCm8iITOi/ft3QPFhVWjqP8oJ6bnP4EJsYc9iccIxEV8Ezus3Z5TjYATr5IzN3T3ZOOVd1pYNPBb+AywS1efEyy+SOeJAdHB7ffes9HBzPDjbWBM4lptPT1UaO7muxqnswfCyhQqMG2MJ6qc844EonS/zpAaNfMiwZq6dtObv0BlonE5zwTGdRbMOYQ4VV8tw+qRZrkIpdtRxpRxqk6X460CA1MsEJP8clmmqAUGUvsny2J3UPfOgAaCEfLkp6BH4tFTX0lxC6FPpOnHQ1dR306OoReAcBUjUvZ9qV1b83ClU0czLVu4Coq0h020K3OY8urWCUgrHrziZzy693PjpzVOGcO84lx+/Zz9XW7pl2NIWOm8Zvy+g5fu7HUTtdNhPADwdHBz+W4V7PL46PZKWv39mnlxdXlz+f/Xxjn/5w88O7y5/sq/dn1/jvjg7co1InffqR91HgdokKk0klCmUSRXH2lHUSlvV5mZCMlX+cV8G5m6e7wt0xrmhxorh6PpZs5yZFlfSTExT17m6ao8dteNztbUbQ7zvo98mnr7dZsgh0EDu57dz5HIGHakNIGZ365BwHbzx3ZsgtSl+NsYc4dEGgdQPorX9XUQDzUuidn+UNKCU36R32tdUCqmahtL0M7ybz0CR7lpkI/OjjVA7qNOTXdRVrlWsCvyOB6C2nyOM9iqw6ZfntsAsWaJqlnWb50MZttPydrdBAPSd3QPEVKiZyoth2bTwor5HzOPRz+z7Fc4CdxH6UE8FlSeACQI8uStaqfoyf5rm/cMVX5mpOji6cpJqKl8+3WwY2iLxqBmJn5D/9aQHsx8cB9D/+8fDQPD5eXkd+tM92ThCsUPQNPHrMU2dNAgnynCj3XX5Z5ATZkiTwt46N0jROszVolClC/99OpZTFz/x/y8GHzkdUzZhOGu7Kaye1aVQXfyBZb028DfGTN4or45kc8ocivOuwIM/Mg3eX5dsQP3lDFudb7/CbRUgIF+iYSvl8i5+/kV6s9yDacW+STZt0aIDeZrn3RnaUHtFfXsKRJpMkw2N2TUh64AamJJq+t/dRvK2frkJoYD1T0WLfLdeW6HLDHvoWxINOKDnaApbXQrRUSorOSnZ3abD9pXqybAGZZaNVLv01y/YX8mylsjHGSKV8BpcR28vZPV21ZExyUSmT4S/r7X35btu+W7aAFiOmUlrjeyHbe/p+tVJbnKBS/xvfy9jelwm2VYJtk2Dhbrk8RZUSfB57nIDl/UwzNLj5PJzyuWZFvOE1kGx4F1p/83kmo2r7tbf5usWfncjN3pRvd9U/l+DSrIXrv+3QSXhW/0303b7YXjjJm9/9/vLDzdWHG/vt+fs/WL/7/dX7y7+end78/MPF2R92lbAE5/rYdOfjlkFOArp06/DOdpzwK4kmnLJzcHRwXx6Q+mHvgHReOfmZ6BrYcGPf/hK83G737sD0IyeOv9DKdeU2/fyI9exDVLnpNzCczc/uRCudlO9eR9LL10Oc5ctmTI0oprXL/MC5y6pWnvnHRzVdL9/Vlx+8u8IPvOqsdrePih0zi9w5Germh1HYSV0n2pUZ3sX5A0rLKLDL1qnwduZI+vsQZRkug22Aon3+8OZg4aIu90xUCptN//+9uBUWFspd8BH/0ajbfvbzh221/Fq2H5KZcaJhqKorwzEVgZN6KEGRhyL3Se8E5vnkKIprT1G65yd6HVc8bc/R9QVUTZuWjj+Bdx84e1Esn6XXGrOKXnL0ZXO+YL5fW2R5Wv314vX3j2FQ6q1dbmPNh7uDij1uM7HnR3v86MPNj9tXt5vvawV0eduaCLu7MPYKPH5mKC+S3Wl1jfGqTnaFe9Sfq7LaVZfxsBhWkKA0f7p28W8s36yXWd4JlqvK+DpHyXeYNff3Qjnx0L1TBPk1yvPqfHU6C5Y5MhoFapBN4RI+ivXasyGuv1hFjb+bdJcF1UlePmYp6rO3MXdu6jYuK9OaZdmIcG02gyB+RD8YPeHISDvSuK0E3xo3LzfX5xdX785Pz2/+YV/ffHh7fmnj78qrs/c352fXm5PNrxh5c3KLf9/ij0fnE8INO3Y//t1JfQcvFbLy8Un5o0xQ/g+PIYmPU3kf38VuvSFNXpzQf+yR+zG2M++j/dXu690hffyS/iNxUjyS9OUGPkHJ29/qH1jN5m3dH74w4r/h2qg5lBeEMlz4//zX5rf/BTA9mK4==END_SIMPLICITY_STUDIO_METADATA
