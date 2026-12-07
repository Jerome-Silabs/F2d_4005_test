####################################################################
# Automatically-generated file. Do not edit!                       #
####################################################################

set(SDK_PATH "/Users/jecloute/.silabs/slt/installs/conan/p/simplf21f16a407b39/p")
set(COPIED_SDK_PATH "simplicity_sdk_2026.6.2")
set(PKG_PATH "/Users/jecloute/.silabs/slt/installs")

add_library(slc OBJECT
    "../${COPIED_SDK_PATH}/boards/hardware/board/src/sl_board_control_gpio.c"
    "../${COPIED_SDK_PATH}/boards/hardware/board/src/sl_board_init.c"
    "../${COPIED_SDK_PATH}/boards/hardware/driver/mx25_flash_shutdown/src/sl_mx25_flash_shutdown_eusart/sl_mx25_flash_shutdown.c"
    "../${COPIED_SDK_PATH}/platform_core/hardware/driver/configuration_over_swo/src/sl_cos.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/src/sl_assert.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/src/sl_core_cortexm.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/src/sl_slist.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/src/sl_string.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/src/sl_syscalls.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/startup_efr32fg2d.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/system_efr32fg2d.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/debug/src/sl_debug_swo.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/dma_channel/src/sl_dma_channel.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/dma_channel/src/sl_dma_descriptor_allocator.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/gpio/src/sl_gpio.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_acmp.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_burtc.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_cmu.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_emu.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_eusart.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_gpio.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_lcd.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_lesense.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_msc.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_prs.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_system.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_timer.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_vdac.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_eusart.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_gpio.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_ldma.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_prs.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_syscfg.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_sysrtc.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_sysrtc_subsystem.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_system.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/cli/src/sl_cli.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/cli/src/sl_cli_arguments.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/cli/src/sl_cli_command.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/cli/src/sl_cli_input.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/cli/src/sl_cli_io.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/cli/src/sl_cli_tokenize.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager_hal_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager_init.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager_init_hal_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_init/src/sl_device_init_dcdc_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/clocks/sl_device_clock_efr32xg2d.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/devices/sl_device_peripheral_hal_efr32xg2d.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/dma/sl_device_dma_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_clock.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_dma.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_gpio.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_peripheral.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/dma_manager/src/sl_dma_manager.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/dma_manager/src/sl_dma_manager_hal_ldma.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager_hal_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/iostream/src/sl_iostream.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/iostream/src/sl_iostream_dmadrv.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/iostream/src/sl_iostream_eusart.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/iostream/src/sl_iostream_retarget_stdio.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/iostream/src/sl_iostream_uart.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sl_memory_manager.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sl_memory_manager_dynamic_reservation.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool_common.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sl_memory_manager_retarget.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sli_memory_manager_common.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/power_manager/src/common/sl_power_manager_common.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/power_manager/src/common/sl_power_manager_em4.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_debug.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_hal_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sl_main/src/sl_main_init.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sl_main/src/sl_main_init_memory.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sl_main/src/sl_main_process_action.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sleeptimer/src/sl_sleeptimer.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_burtc.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_sysrtc.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/udelay/src/sl_udelay.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/udelay/src/sl_udelay_armv6m_gcc.S"
    "../app.c"
    "../autogen/sl_board_default_init.c"
    "../autogen/sl_cli_command_table.c"
    "../autogen/sl_cli_instances.c"
    "../autogen/sl_dma_manager_instances.c"
    "../autogen/sl_event_handler.c"
    "../autogen/sl_iostream_handles.c"
    "../autogen/sl_iostream_init_eusart_instances.c"
    "../autogen/sl_power_manager_handler.c"
    "../autogen/sli_cli_hooks.c"
    "../lcsense_app.c"
    "../lcsense_cli.c"
    "../lcsense_app_process.c"
    "../main.c"
    "../segment_lcd_app.c"
)

target_include_directories(slc PUBLIC
   "../config"
   "../autogen"
   "../."
    "../${COPIED_SDK_PATH}/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Include"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/inc"
    "../${COPIED_SDK_PATH}/boards/hardware/board/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/cli/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/cli/src"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src"
    "../${COPIED_SDK_PATH}/cmsis/Core/Include"
    "../${COPIED_SDK_PATH}/cmsis/Core/Include/m-profile"
    "../${COPIED_SDK_PATH}/cmsis/Core/Include/a-profile"
    "../${COPIED_SDK_PATH}/platform_core/hardware/driver/configuration_over_swo/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/debug/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_init/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/dma_channel/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/dma_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/dma_manager/src"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/common/errno_error_codes/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/gpio/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/hfxo_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/hfxo_manager/src"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/src"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/inc/arm"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/iostream/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src"
    "../${COPIED_SDK_PATH}/boards/hardware/driver/mx25_flash_shutdown/inc/sl_mx25_flash_shutdown_eusart"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/power_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/power_manager/src/common"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/power_manager/src/sleep_loop"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sl_main/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sl_main/src"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sleeptimer/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/sleeptimer/src"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/udelay/inc"
)

target_compile_definitions(slc PUBLIC
    "DEBUG_EFM=1"
    "EFR32FG2DB010F512IM48=1"
    "SL_CODE_COMPONENT_SYSTEM=system"
    "SL_BOARD_NAME=\"BRD4277A\""
    "SL_BOARD_REV=\"A04\""
    "HARDWARE_BOARD_DEFAULT_RF_BAND_868=1"
    "HARDWARE_BOARD_SUPPORTS_2_RF_BANDS=1"
    "HARDWARE_BOARD_SUPPORTS_RF_BAND_868=1"
    "HARDWARE_BOARD_SUPPORTS_RF_BAND_915=1"
    "HFXO_FREQ=39000000"
    "SL_CODE_COMPONENT_CLOCK_MANAGER=clock_manager"
    "SL_COMPONENT_CATALOG_PRESENT=1"
    "SL_CODE_COMPONENT_DEVICE_PERIPHERAL=device_peripheral"
    "SL_CODE_COMPONENT_DMA_CHANNEL=dma_channel"
    "SL_CODE_COMPONENT_DMA_MANAGER=dma_manager"
    "SL_CODE_COMPONENT_GPIO=gpio"
    "SL_CODE_COMPONENT_HAL_COMMON=hal_common"
    "SL_CODE_COMPONENT_HAL_GPIO=hal_gpio"
    "SL_CODE_COMPONENT_HAL_LDMA=hal_ldma"
    "SL_CODE_COMPONENT_HAL_SYSRTC=hal_sysrtc"
    "SL_CODE_COMPONENT_INTERRUPT_MANAGER=interrupt_manager"
    "CMSIS_NVIC_VIRTUAL=1"
    "CMSIS_NVIC_VIRTUAL_HEADER_FILE=\"cmsis_nvic_virtual.h\""
    "SL_CODE_COMPONENT_MEMORY_MANAGER=memory_manager"
    "SL_CODE_COMPONENT_POWER_MANAGER=power_manager"
    "SL_CODE_COMPONENT_CORE=core"
    "SL_CODE_COMPONENT_SLEEPTIMER=sleeptimer"
    "SLI_BUILT_WITH_LLVM=1"
)

target_link_libraries(slc PUBLIC
    "-Wl,--start-group"
    "c"
    "m"
    "nosys"
    "crt0-nosys"
    "-Wl,--end-group"
)
target_compile_options(slc PUBLIC
    "$<$<COMPILE_LANGUAGE:C>:SHELL:--target=arm-none-eabi -mcpu=cortex-m33>"
    $<$<COMPILE_LANGUAGE:C>:-mthumb>
    $<$<COMPILE_LANGUAGE:C>:-mfpu=fpv5-sp-d16>
    $<$<COMPILE_LANGUAGE:C>:-mfloat-abi=hard>
    $<$<COMPILE_LANGUAGE:C>:-mcmse>
    $<$<COMPILE_LANGUAGE:C>:-Wall>
    $<$<COMPILE_LANGUAGE:C>:-Wextra>
    $<$<COMPILE_LANGUAGE:C>:-Oz>
    $<$<COMPILE_LANGUAGE:C>:-fdata-sections>
    $<$<COMPILE_LANGUAGE:C>:-ffunction-sections>
    $<$<COMPILE_LANGUAGE:C>:-fomit-frame-pointer>
    $<$<COMPILE_LANGUAGE:C>:-g>
    $<$<COMPILE_LANGUAGE:C>:--config=newlib-nano.cfg>
    $<$<COMPILE_LANGUAGE:C>:-fno-lto>
    "$<$<COMPILE_LANGUAGE:CXX>:SHELL:--target=arm-none-eabi -mcpu=cortex-m33>"
    $<$<COMPILE_LANGUAGE:CXX>:-mthumb>
    $<$<COMPILE_LANGUAGE:CXX>:-mfpu=fpv5-sp-d16>
    $<$<COMPILE_LANGUAGE:CXX>:-mfloat-abi=hard>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-rtti>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-exceptions>
    $<$<COMPILE_LANGUAGE:CXX>:-mcmse>
    $<$<COMPILE_LANGUAGE:CXX>:-Wall>
    $<$<COMPILE_LANGUAGE:CXX>:-Wextra>
    $<$<COMPILE_LANGUAGE:CXX>:-Oz>
    $<$<COMPILE_LANGUAGE:CXX>:-fdata-sections>
    $<$<COMPILE_LANGUAGE:CXX>:-ffunction-sections>
    $<$<COMPILE_LANGUAGE:CXX>:-fomit-frame-pointer>
    $<$<COMPILE_LANGUAGE:CXX>:-g>
    $<$<COMPILE_LANGUAGE:CXX>:--config=newlib-nano.cfg>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-lto>
    "$<$<COMPILE_LANGUAGE:ASM>:SHELL:--target=arm-none-eabi -mcpu=cortex-m33>"
    $<$<COMPILE_LANGUAGE:ASM>:-mthumb>
    $<$<COMPILE_LANGUAGE:ASM>:-mfpu=fpv5-sp-d16>
    $<$<COMPILE_LANGUAGE:ASM>:-mfloat-abi=hard>
    $<$<COMPILE_LANGUAGE:ASM>:--config=newlib-nano.cfg>
    "$<$<COMPILE_LANGUAGE:ASM>:SHELL:-x assembler-with-cpp>"
)

set(post_build_command )
set_property(TARGET slc PROPERTY C_STANDARD 17)
set_property(TARGET slc PROPERTY CXX_STANDARD 17)
set_property(TARGET slc PROPERTY CXX_EXTENSIONS OFF)

target_link_options(slc INTERFACE
    "SHELL:--target=arm-none-eabi -mcpu=cortex-m33"
    -mthumb
    -mfpu=fpv5-sp-d16
    -mfloat-abi=hard
    "-T${CMAKE_CURRENT_LIST_DIR}/../autogen/linkerfile.ld"
    -fno-rtti
    -fno-exceptions
    --config=newlib-nano.cfg
    -Oz
    -Wl,-Map=$<TARGET_FILE_DIR:f2d_segment_lcd>/f2d_segment_lcd.map
    -nostartfiles
    "SHELL:-Wl,--wrap=_free_r -Wl,--wrap=_malloc_r -Wl,--wrap=_calloc_r -Wl,--wrap=_realloc_r"
    -fno-lto
    "SHELL:-Xlinker --gc-sections"
)

# BEGIN_SIMPLICITY_STUDIO_METADATA=eJztfQlz3DiW5l+p0HZMdM84L+btsatDZcvVmpUtryRXT8d4gsEkkSmOeS0PWaqJ/u8L8AYJJgkSAOHZnsOlzCTf+z7g4eHhevjvi/vrj59vrt9dP/xNvX/48v76Vv38/uP9xeuLN39+tq2vX396An5gus7brxeL6fzrBfwGOLprmM4JfvXl4cNk9/Xizz9//frVeeP57n8BPYSPOJoN4M+RPrVdI7LANABh5E3fubbtOp+Txz67QfhLZFrG9KgYagBONnBC1dKNqWU92bEmKNADfvhyr8P/QnmZgotYH3wA/t8bD8o5IDn3IfB+fjPDP8fAZumL8aefeDBjwGnGD12kv3Odo3kaWNJH1zKAX6jRY6HYM9mTpgWK5wJL1S1TTR5XTScIp4+x1hNwgK+FwIAPhX4E4i8t0/kWf3PUrABk5dIm3tW/qbbmaCfgq26gm5alha6f6uSrLvQB4KTIc79DBZkiPjoCCwAvNG1uCg6u5htIdui7FrcaMTlJNsAhOqnBd5eb/CdTB7BVmKFq6IbOSc3j8dnlbEgmdH4+0GwVRIHmh+qT7tqcVNnAdv0XznwqSnxwgv6Yl65nZa0eLS14VIPHKDTc705WjJwajOsPdVpvZkmHUP7KdHQrMsBnLXyEHyPfRNrCyDDd11knPMu6jZmozjnSH4DtwQ4BMO4AtSh0YbG194CXv159erif3N9c/jK1jVghClFC0ykXdr0GurtXAxy1yApjPzLV2WpInKsNG4KhhtoBlit3BY8htALmOh6hAgsEqcEzFY2iGs3RoXAOZVMIZ4vcTErFdb+xhX33cKXCWN9zHdjO2Bd3JlnVtVCz3BNrBYat5V6fW72SlTBmAp5QMSVm7/MVzrh48mCCU5utyeeFPw7suFUwriaNGLjZbIs2xtzwwQ8PO4ujGx99N7V69sp9g6A8dBAWBaUPfAShZkC/OVYoBB+aphpMEPxPL/S8r7qPP7It88CEUa2pm+GLGhjfVGWubKabqUKsg8qrKBo+ur4djwMIL7S81vhGw3vv40Fuy1sN796bkKPr3GiHoJOABjFXH+6WyodflfcUQpoQuZHfkQ1JGu7nQuhDI08FR3+pHE+KkTq46sCrbtOa/g06RjSa0pyZN4uN4agsjouNtppvD8s9/BKr5vzTLKmOWalkZ3nxzBJ2MyKwukftQ/klCIEtIWMCLlrCBM/Uy8SuE2/GxsZyRof5Yn5cLxTTXu3S3nq8Uk8pzhrRMTG2XLqq6bYnH+kcFmu2eTwmFdkEFWOuh8jXbAnZ5rjY8w11OfkmuBjz1e1IQrYpKsZc0RKAhGQzWKzZQhTO0ZWRcIGMNWdbg9ID3Te90PVlpF4DyLoEPMuSkXcKizFbIKX3Aly8VzIlJCPdHBhjxsfA12X0XzkuxnxPnu7L2EHluJjzNWWs3gwWB7aq50rZhDFsjHk/HuVsxTku5nyf5aT7zIOtqcjosVJUrLlqUo4fMlis2eqa/ghk5JsDY8z4G3gJdM2RkHIJGWPOaKVEPr4pKvZc/aOcbBNcrPnC0aaMdFNYHNg+HzQZR/1laJxYo01qpiPlxDQJIutSAAFwAhk7qxIy5pzjjeVScs6RseYs6VjC4jSWsOQcS1h8xhK2ZloH91lCwiVkrDl72uNBziW2MjTWrAMZB1IpKsZcPd2Rccong8Wa7dF+9jwpw+wyNNasfRkDrxQVe65qYJ4cyE9OzmV0jLkHuq+F+qOnyThoxsGxZg7k7Z0xbKx5S7nCGHBZYQxeAv14kpFuDow9Yzm3+xTAGDOWdczIa8QYyTpkjHiNGWXdJsBrl8CTocnYgjNYjNl+N1wZPXQGiw1bOz25Lw/RMiI+G/VloUoCxn2nPsULnR7t9lA95wpKodPvJI3p6FQnaKoH8rTQtU0hfixhOYOAZ5je7pVMOCdvCulxcOip0iG4ddcAqm5pQWAeTV0LTVfI6i/OowHEAF6mFMQaUQypMeBEQuZK8SrKtA5BDksBiAnMKi081zuspSCZYzSOTO9A9J5piRn41PDnmocx8IWEQ1X0PmXIQ8iBFfqmIyRmxbEXegeht8xghEabqx1W8loYCZmkrZZ8prcLeprYrxp1Ad93XBX+G6ejM8CgU8x0IRyx0Gt4BBZ+TXdcHUREFEbFODBvKPrAHxg9J32cgMPOaWFDwDNM71Dfjv4JwbMtnkNVOwNfL5xDoXcQerTJ0rKCEfCXNA/vrcTDz9Qy8/f9BvCwMfbPhaFb5si9R5KRTESXkRbUDKrLQ71EM/VUDzGpWvjiien7yEQK/WzopPnzRiRUQsCGkul4kZC4toFQrp+RwbnfgGP+LmSI1GRzJQhsSGn+KbJLWf7GYIVh4BI3NvhTupCw3dQFdIrlIsyCq7J+xqY+HqMyBLYedjxOJQRMKI1HhV2tmO6YzcZlR6TwYuPxwTAMpmWO20MkvAggGBEbJTwpk2IXn5iZNY/JhnKjiaBpH+yuhyGDL1bBQvnqiVK2b0F1VtJeOA4SJCY2WRWsPmpCMsec43sOF4uegCRbDRQJq7mEjDFxuchyMWcJLZmTEUtpv31Md/iAkdUEXM3hjmZJ+TCcBIm1V5CKJbPASyKGBDjSBWTphUnSRGQpnrjgRDo5vBwyL1dFM7wJphJRQgRZ2KVYmHGLs2nJQi4Dw4ydB3zTewQ+7N1l4YhD+vF6YKyVCfTZlUJNu6UqGqZtXhZ2PROynG/zspDrm86vkZ2glGedyPVMdNbFn8lCEYfEgan41eqOfPssYw/34rGro9lI18WRJ+dJngXdSNFQzgmzqlfHoYksaeh22RUzyiwtdiagUroQwIwER2iJxsoZGm+pMaJZDRmsOOVI9hg1kLIOMdE0xvjbraoXBI/QCSDd1U69DOfH23NRu3V5FLcUlys+Mqoikq9tFPdWSjD3UoARWn2F2rz6cCQMJgbxC0JD4DuCA94ayWZMDCLekmTUQVii55vOVikG6QecrigZ50gWlPUeOBLpvBvKQC6PeyujEdkYynqz1lDFMrzJlyWOsEjYRpLl6raJSx7DnRPonkH14/k4zD7HKtfUy1WxMLafkenVwUjnxmNT9iMvZOHL+9ln9X7k1ktzOxqDbgdmoDqwctQn0w8jsV6kVrCxTWjotBURl7D7U2tXlVeBjl9KTah+uNGzKVvpZt3ZwOLtbEsiD8K2sT6PTj7P7AahDzQaZ8gpuM6QCK3EVGdedyUMDOw0lZbddicBsRIUhvx8EGr+CYRqEBpid2408qxDYsg3kqU2I/Z1adia4T9Jwa6A8uMNf3JPIrIjzgoyi25KGBgMeSSgZLLlVHOLElTWgKtR2zyWDOwiVtxMacgRkLBkl3pBKfgVWKQLZG1gu/6LPHPFOB6R/SmuOetV63iGuxdcpmq8wJ9MHcZeCEqSulEy3k0YGTTYiqI0CeHY/M/gYl7/Wcw9OulzwJjXtEjP3KmK2YQOlSL0XFfodvVO9ZqB4sJWlhbcgo1DKz7J6LgLWD/eYFAah5FG4wL8RVpdklEtwWLf48NeBjgooIAAndB3hS4EEdl3gyhdKO+53yHW0SL5/hn+u7QTjJwK7JVIT4spjx1tlpSxARibeyuqwsX3rN2J9+9ZG/0ESYHq+SYcfghNPnemENpBCls5rrZhCwBPtVzX49QExe90qtdDQbJukP23PXXiLy1xfu7HAIdISMLhfhWew+PkgKTwPFgBnEEo0zVCDR6KzRgBt/3R6iYNm2tohg8QSEYuFc0CE4OxgVTVSYAjXdCPxmqaSRNn85q4hyiEJ3JL9eZzH2UMDMbmmbh0PCgDsxIUFkPxqliBLQ5nSMbCqA4939VBEKiaLnpxhVSNdTQ/4NRc3tJGsJhsjqqMgUNrl4AZ96YwMsc6Ggk7WBhxx1cmj9/HFljE+rBMa3EJSRkHg36oECg6oWSNHAnM8LaHy8zuHJekEiuQmLM9RLKRzREx5ypV68QR/XhRRsnPjOMS8isCyziY+rtRiVWBSNf5RgawtJfxO94Eh8hmnWjMmnShf7jDSmSpmm8/bWz1pOvT+3FpVaD8eG4qrR2BLTktxtQ9FfrHa8D9bpEzfPOpY2BNyG50iE7ju4YYhhp8F3J+JymvWayzyLhTAvDjNZ4CvoD2g5VfngmqBEC6HhBlGtEfNccBlgS2XoARae2F1nJOmxIQNnl7DBDovumFrq9qluXqGvxrfJpNqH7All6qNIFtvVSspew9JSBsrCcVmCZAk4ZgCQ+jZF4yVGENCUcPMHpNNqGSrq9C6Z/H76REZcFPKw2py/w1fc57WXyzqDTi5UJLTZw+abgcYxdgW+ah39CFztArtQVsVdNtT4SJxxRj4y4p7X1pOpQhbCYYQ95jtrcOXbcj4cBTnUNggxFgAwawhaX+wJH3SPNRBy+qB8Kg9+h7asAtXUi2bQx3qnMQbBAAJxBySzMOvdA7BL4diHeJqc4hsD1fyBW/GOxU5xDYwUsQAiHZkjDkhdoh4IWtLmLY+6wg1qA/GZp4M8+UdgE+LFEjg4BOQPidFA4KvEtKhwd0opHnWocGdKKBpzoHwkbHjDxNyNa7KvqS6t4k0PTNGOWP6x1SB1oQADG5c/AGm6sd1mSFXMBUabC0dyvV7T45YCjc5nO1Q8D7mn2MHPGOsqR3UN8N/EDQblEMfknvMNPxhUzIVwzHp5x1JwNXT8ABvinedqrKh85CiMYPhvt5centcOQ9Utk1gR8rVqhpHzyhIppBj3lp4oSKaNypThYTKsKhF3qHTqiIhp7qHAh7rNaKqx46KyQafapz4KyQfhRysBZDXqhlMKU1AvhU7XDwo0U5dfXD5+dEc+izf5s8Pyc8wE+VMpuf67eUW9zq2W89d9D0X2ClR1KEOM6Can7LT6F8wJROch2qsHiZTINB4JxKEhVxknkMDj1TOVZ62/w4LDLtQ1nA7l0FTmSP2D4wCAz4jMqEBQdx8RKZBoPAqZDkhyID70ZCOAxGvILoIC48PEsNQ8KG3dicBjEpXSU+GhsiBnaMxmtV56AwsL2x2xO7ViR47HWOEe0gbFBWhyE7MPFoU8CehlKpZTe8YvqZRLuj8Ri8c60cb47Gose12o3R4Wgkhu6vwqOz0WgU+plHUWNyqiFhFEWNzIkRk7Frh6JOWExltf1cuxJe843vmg9auj2mR7Rh+R7NU+TH98WoLpSDztmOf0RId3n62Kyks8Mu5FLIrCfF8uMdGULA+UWMHQsxDSJTLNIeIWr8ufmHaqUdXFgiQWO9MWvvsZ4RjjXBWoxVs88hmpRcYVHx56z54TqHdEOJpPSCCPYhdQcWVd1S73quombqS8iFlTqLmtrhtc48E2YHAjSZLyVN4WI/K2v1aGnBoxo8RqHhfh8hkTEhoXIdVjrYZnaXAkEFV2+R9qIEtXlq2kbSDb/2Srzxo6SZl8YoeDqVM0aRJWmlNgrJ7h6QJHjT7cCkiN3eufRx27WjW5HR9lrDy/bE893YHnv35zFFVbc056SynRyPJc9QmcxSkrMc76ymtndnjrLQ7WzV9thuVT6LHtfJPF6rHbtJSssAng90LQSGqlmmFgC2AzkC4zbdnZgT7c21Pfg12z1XBAJ1bb0h8zhM0YiY8gRFBXD4exwmg2e2wS0BLa6pvzkgPyDIFjJVfcCioxW6vVxyh1pWdB4ow06Q9FXF13rd85f47n8BPZylr8yahVp6vHtc7SG88mo3JVn2+gHKyiLOKA3AyQZOiLb292FHeP2MMvREV7Ms1c1jm1A1451M5fXQQZDQ0RwodVVepagZSkWE188o84Fm2GBqG3RKSq+dEX7569Wnh/tMeLwUj3pp1Av4ESBqPCMN3e6Qmim9KPAcey/jsxY+/pzjejPDvi89bybeDn3dWAgVFV1eiZ2sqZvhixoY31Rlrmymm6nStDD0Pk60N7s34Tuuc6MdgtnVh7ul8uFX5f0sj855o0ivpoxHvcx0Nc5G8eeTZTzWLVO8wnhCSZxCV/9WvoFsLNVsWdejEq7CZ6WhLE81Ggc1fVfA+BtKNW+yONNM0peO0yxS3WiiXWwx43lABRKGiscp6ZJiIU43P4UkrEcGvu+4KvzXRddEGyAQalJZwk3+CvEdnuJM6PH47I5jvJhmoSGD6YTQoCIvHId4Xf347NGUqkAIbhDC4ZUtttyTSwHHqfOKbrYVznKBSlyR1K4OHks1WslNepsxERRXlItDUbpbUrxSoU4Pv8NrFL1C+RY3HVV02pruu+/BEUXncEBUTD29v/rly6/q1YePXV/IZ2l+mS/mH9YL5frjatf15fsb9d3t+yv4z8fPt5+uPj2o93+7f7j6GM9yPWlWFM8SxruDKUT+cnt59179dPnxCpPzT/83csN//eXu/Wo+V35JPlFLvbv6jSD0cr6gk/cXKOuvl3dXqdT3Vx8uv9w8qHcf1F8uP71Xd5vORViRdP/l8+fbu4d7VcmE3Q+VxBBUJmq/WHcW9eHfb9UPd1f/Byv25X4e/w9Lq1C220vGVrGilldpDu9ubt/9b/Xj5afLX6/uMBXYrBOVglz25cPlze2v6ue7q3v4uT/I91e/Xb+7Uj9f3V1//svV3eUNBjSdByhnieit6OOl+u4vl58+XVVUlK95GiKcVNCl0XV/4b9+vr7FpCa3ffQV95fLuCI/3n7ChKKzFMQQhlJ0DW120GyY2BtYxDWx6OTXMLGwy7h7eFcTnByP6S/6+tPD1d3dl88PRKuoDZ+6Knr38f76Xv0EW4z62/XdwxfUWvq+qf7l6vL91Z364fqG5NSSpXYHNj/1yfTDCF3HPNQhfbz6eHv3N2KR4IOb/io+3/4VciJpwMLlAU719g4vLj3eMdY7ZLm5uvr8cP2xArZ89XlX0dfqL1+uYRzw1+uHv6g3N79VozDLPPia//IB3w/R5aFq/ER8yHFho+mk0g/nE9LToetat15KC324jhcu82+nkT5Fn6C3Np24uNz4+3OPTXUvqlZXCJ4n9nIpQvuxov3oPa0nQXV4xke15Wqhqh3MinPzq4vRXbRn26/OK883aQVAj9D2F9cAmPZkEZpae7xk3aI7eSb9z318axem+g/5boYodE/AmSVPonWkqdWnSChA2WZA2gkdq7kxgzBXlYFFzSPU/BChq7aSWaGCcy2i/MXxihesTvTfgEVdUmIwtFAbU7+jOa6qq9CRMdGO8ojbh1b1+WOs9VMYLWPNlOXu2maoHn3YY6ieG8dLY1S+q4JnHXijGZ+r+mFoiq541qzpdI/AONsn9VHz4lBFfE3rKvT3jhF3zuVgZVGdNeGh+/m5Qfu//Mtiy1//d813TOcUTDXLGqHoc/XgOfS1MQF4wNCc0NTxiJGwS49rJcC4LV4qD8aAgZ6wzd/jjTb4gMj8nbMTYK2aNtCJ70K3wBPAG4EBjlpkVdfUyABs7RuIA1rNt6eW9WRPYRB5AmEVQtNztcHSZJL88BY+CGNSB0wAGlB8/Wliw0ffUo6lBsMLHyP7gAO00+9EqK8O5iY2/OZtOqSbGIuNIBjEgR0Eg76fwO/fdh7k1XUUvUI7nuLZpv5rEoTG266d2DkFnkcDB220b+rUEkidezbmoEgRzuTouJPk25EgNQR8MbDybyJtKovK1KbZBOiE7I6dEtMyEwWMqrSyDlytRlGTv8bfiC4kznj6lU09xJv8Nf1utPLhh4mqjBrDn8nt7+JLhysaqnJpnoCaHNFvk+I30YUkDhpViZ2fNpwcs99HLDnxEOna4vnJr8kRPTCJH5jkDwhvoiOApGu5DSOqyWmEpsoPC1WZNE3qTibJGZe3DvgOf5yg56b6cYSSEoSwcSL+zKOisJEnLZqea17y6r/SNRgTr5FOPxhcRzeUkGIbksyCOERblAjyIVXyWbU1rxISW68mHzXv7R/+ePvl4fOXB/X99d2fZn/44+e723+7eveAdub9aRq/JQLueAu6yd7eqWmAabqgXQWdbplzPbwqwdFfKseTYhzmi/lxvVBMu7bVtkNpnfSmSVX6MkF1Ovnuw1qFcQQAKsqKVP7ShgNFV699rZO/9kH2PUaqDcU//a/ny381j44BjvBbtG1G/e3q7v769lP8yx/+GE+Gw58+uSH8NwrgoC19cJJcbGAe4t0tWTGhogM22k0NXsG/PQtoAYjfjP/1DHQgH/51f/MOFSASDWvyCdYo/EuPgtC1SyLgn4bpw2p2/Rf493cz3uc9gW7Lc/1wkj0W/ClGCxzDPMZ/3bxXP9xc/noPH/6Xt6gMqAol9oxW6FK+FdfGSW+KmqkMPbe6R9hy/mF2/yPMjs4CIM1pYFraIYjdXWAuldgOdCOcJtv4jENkWka852l6cqJpvpZz0NK0HCVDKYkrnp0mD8C46GhpJ1KeuH8YkoSGxNN/wTfR3NzE//48SZPEDHJkPcwYDoMoDDl9OjPlfxjyPwyZiyF3jpp/zB65Z1H/e1oIyBZYhz5ZwN20lYC+pIkch5rBmbko2QASpqPGgNgntMlJdApusB01sFdANKdu+Ah8C5JiQLj1LWKO6nNabBAEkPnEAs4pfHxbPZ4noNOlKuLy8/9/FnLNTzVPqlI3smf4IRc3Qb3tJG68LN2C1HD5jX5oxemmr0eW5hvAg2ENcPSXfpsk5WGEJuOM2hxs9y2OQ0J6BjSK4QFF1bzJ0gHEn3568+dn20KPJlmK4cOL6Tx+GUpxDRhbw6++PHyY7L5e/DkRkM035ge5In1qu0YEm1QAwggtcsVbFe9BGMZbSY+KoZbSbMaNLlYBJXnAD1/udfhfKCifyZzxAxfpn5NHesAqW0Q1f3u6yEJyF9VHp4EV75MLm3O9V3J5TnVfz1Ku6n4SXiFrgOWbV+9XUp5PQqfQkiwYt4+LVxfpzLp6d3v7cPH64r+/Xtxd3Vw+XP92pZZ/+nrxGuKcfr34O3zn/vrj55vrd9cPf1PvH768v75VP96+/3JzdQ8F/AeUkGK/SrKJwub3+j/+8xXKrmq7T3AsdvE6boOv8gfv3cjXk+eyK83qd+4UKWlflR/SUeLztp9U0wlCwu+l4/GqG+imBcd2cfawBnnl50M0hGl6Ms4KTf4tWSMOvrvND+RJ8VRDN/Sm58pZsZqeydInpSl71Cfoh5qexc/mdnzKBye0waLp4cbkQU1vYMd3mx4qjs2WnkAWlriC2FYzV/H648f4y5+gr3GC1+m3cIj+9eIxDL3Xs9n3798z1wxLZxYEs8yFgPjQL3yyaI1f06aHvjSN+HPdBb1LQBE9EHrRM2xM0s/IG6ZJXpAnDH7ytDAEfqJv+s/oX9TUi9absfo5LpkUHeSNJP791dAmmK0oJ5mBJ/c3l7/EaYtfFT/dPVyp72Bc7DpoviGtoYaV6NIveatOO5H8XjD8maTl2tAMDDXUYLDV5ZHHEPYmhKce4SMWqGJMf0SOQXMgc7KG4uf62xl7VddCzXJP9UdKaSHOKSI/VpMGnpCyhI1fl4L/XHs79wRZcdQE1J5olhH7prQhnyHW8nyL/DMP4l6iqUjMpPpd91uMTSIH8ZBOI/74LgL+/zQNqEz0mzSFnKr4CEINbZKUraSxdPDdi7300qv8kodX+ZUCr5ruAXhVu7zhVS1//6vGuxdeFenmX2FJ8l8Rb04gfJuIp85+TrxMcJig7FI/ailnL4IcJq3UCYpI3HjmZjE2CIZceHcGQftNMb1eLl051Of90gVAlK+Xr46he7Xpfqu+Ump3fNEJart8ik4aflPRmXcZ3GfMWjp+5XRn6VRXXMzyPV6qptttvpWRotaKZKPnAEu0zQCZaQp1IZp0u61tstGD5grEKIKPO0dXjC44NoIhU7zr2W3z0YxUelZbnMFGERBkGEmfK0TVETpAMYZx8nRfjLnHMZ4oRSraZiJE2+NRVFWhiUohikxFjEWYmiBPa+qa/giEqPoGXgJdawtj2ehC429BevyjGE2wnxKm6PmgiekJM2VottZ0BIWAFojnIATpilcRxOgS5m8tUf7W1kzr4D6L0eVpjwdRgwM7EOPfPd0R09l7R/vZ8wQ5Q88X4ymgHjUwT45midEHRyFaqD96mpjeKwAi21cgaDASwDDj2DZZx0yVqDG+uG4kEtePiBs2PhmamHr6brhCbK98+pKnPjvdLcJRR3K1ippT46AqWeKaxUdnI6+kiv0caqaqSqqXpnMXD9a/7VdwxXXDaGIZbT7t2yYrkkLXNns2OlzSoXVBrZMYVEZoCSIIzCMc94btayodxaJPjCR1WSjqKMvv2WZxOcCJekbEuJwA7WRnIijUwoiJqQehb7au6nWRZDI3rXSVJ22MQ1xHvl4U7xdEaTZtFvKS6mQhKKkEFpLQ9JJl9VwXq16PjG2k7FeXmMgUZCFyEEr8duFsi1f61TC0Z0UPCgbOayjWYNT42J3WezWmUY/JpZSymi2JZlW3JdHE4hmiJ7tOGCnovwBRFpai7bBjpUFYfqMzCjv7rzzjYgbEM5igAcu5FTk9Oy9MSu8l36oUNTnyzELYgDioIqhv6FITo8YnGvpGoZi43mupuJQBQ16CIHa1198FYGJ6L7zgUobM0GOSes+zVqWwK+nek5eYFF+zUXJJBpKGzJdVBcEhLzNBDNvugMkzTE7/WSRcTKcNfa2SUEAzvCtAvXbW3Q7otVMxSS85XA4iNVwKYCMl8dnDBQ2NjFIxyMcykJL62OGSkI8dLgW5xeFSUh80XFDiMobLiV1GLzHFXbVxay8+Dlp2aJM6qJ+rCEdHCKHg3hEvWdyQEIossX/sQ5bXf68GWV7viKFRXDytx1TokCiiUSIrK8ckcrDwVHAQHYbEQI2yuUgcFl6VJKfD/lLTHOruShL7d5lkeXHTZCivd69FFpe2IrYSe0dk5ySWjJ2t7N4SA+DHy3K6ZeaLIJbZz7zJslTNP0V26TgyG6npIWOmMk3Hi3q6uAaJofsNOObvPQflTUJfvL7LlmWJ2SIHrO7BplPIKlU3S6lZdbOUmVQ3U4k93W6DuNx6GAk1WbfHslhGjQcT2TPALOSVMoMULaj0JW/5Xc619lBi8mORm19Z/kD7a5Of9GIKdzUdDvSyUcKNkFkvOPaVX1WSMRqmqZQ/p1gqxlPqsFOQLxxXcvYMrZNUYFZecTkFJU1JwcX7l557719qUJZ8LGsrzUPEAwk+am2tpBKtqjIuRNwY4hJkYghk+b1nGTpJ7z8p0kl875NUnaQX5iRECYs4tqIKb/aJKbE0VVx+71FxJ+n9B/GdxJcqe5iSIktSeWMKk8ikLLu0q4NJVHJe9sBpj2YlZiWtFMpgM7S9lTPO5VNWpe+YSzd5ic8mNcrSB1VAm3QmgRpBCV5CjOo5luJHXohVh4b29MVZPhz4lPpk+mHERxNKBVb9gbWetI5qP6iDtmG26TOZE0tTpuXlln7mI3XQ6k6r8Ii1aJNPcRRikY81/Cde0hkWSGbuWXkMs+4GqVlx8BE+ZPmiVbgPQs0/gVANQmNoONSoJBqMH8++mqf6wr4dZjFdNKRZXzkoMuuaQuCEaYrZDhng6JRmicrw8mNZQ0QNqvHiaDbsQ32AXksOJPDX6qHU4mLUqOl2U/7aUlMUoSjxEBxUVa2eg43XGhaLCsLSsGauAvtyGJN2+cmJDfZaTH40UH1kR2Pq+a5ZV8o5bcBecVNlEpmpnm8+oby3jMszTgiuWq7r1S2QMcMzqlJjFKiQxaCyRWO1IpnUIPKumlmkKoV/M1jAapKauj72wtMUuaqm9z9SWJWfdT55kQyq3CapWZEwF14pEobyTeYVml0iUByCzb5hLNnkITo/6plLHljYzZLTfaK9dyp11jFkO1RnJTwKy6woGVbLkQEs7SUzy+QTE4lpgaQSBxUBSaKKshFvbBVdbHQvUS74/KqG+/ijZKngu2Z/l6Y4O10AJX95FpcYFDc2zWpXMUlT6i03W8lf3tKU5Lt4LJLK+OwG4S/xzWv/KNZhxSpNgf7nxasL3fVMYHwwLRCkl5Llt6elj73Kb377rIWPcdm13DAF33B982Q6mpW/En+bnhiEXyxexVLQnCX6tN/tt8pqu13ElVxGkNVnFQJlb3wmpw8d1MlioSy2i81qseeFlXLjCWVRr7Z7Zb+d7xXe8DuE4LRFv9zu94v9fLMWjr0hbqUjsF6v1usNNxvvN3qgo6DM55vlYrWb70ZnUR5n0dbDfKfAutiMzqF/Y1islf1+riiblUASTeN/Whc0X63W281SPHTCBAOlD9ptVts5P8tpPIVO6yo3+9V8oSzn3Nx8w6ln2o5/s1svl4rCzSk2noam9HvbxXqxXMy59TyNSXooC3Sz3m/W691aDNDiSC+t91oqmw0sTjEwB/gqZQ2DDmXLDWf3I77UHmC536x2q+U40KuHiCmLfblXlO0Glv4Y4HtBXqKWt1ysuQVGHRMp0JrJfL5aLpfbNbeOgi5VA20osVpu5rv1fCkAffvhYcqyVxarxWK1V4TYTNNhakrM69VWWS72220NcutcAfmaccp+eLFUtivY1Ob0+s9cmU3baLa77VJZb1eDSqGfxe/2ymaxUOY9VDdfhE5ruHMYA6/m200PEO03rVOC2e722/1eWdVj8lYs525yp54WWuzX2/ViXZ8WaoDRZVK9B47VUplD+1A6F0eH68QpMcCB6Wq+nO/rQX0fCPl15bQlsVZgJKys9n1LAr/em7aZrpdIudK5hbTct049VbabbzbrHSGAotXfqzls4BgfDkG39X65VX3lNnL6ol9sNqs1dNA9dKtNl9XTOsjNYruc7wjz2e0QyLfc97OC9Xa+XC1WhPCoL46ezhHG84vNfk7tHCEO8ISqI7u7vldjnKMZBhhr9fEEuPp+U3W7zXy73Sr1MK9dfd5dDvJGq+VqvkcxCwsEvUxxudnDwHG962MBOYJ4T9NQW9zul/vtZrUdVBsxkjSCGdZItxtoHKvdvo+jboHTaxiLZmYW8162Wt1zOaTJoM4bRjLUMCzT+QZ8dFn31DL6TfDu9/vFdlEfYHBZiiwuBaH27fP9RtltFG7rkGeumaDDullvof/f8Js1b76jgzZ02O93q/2Sd93TXYRDO0JfrDfQMHhzIF18QT1Fud3PoRWvRWEt3fZBG85Dp7iEfQb3lWdi2jfaETEMOFZwSMx9if9MGjTqXnkJY8T1nv+2hLNZ62hnqVfblbIgDDT4Yi4n9qLuNZY72LcqhHEpZ9vA8+5RLxOuoFtbEaJHvqirmdlog975br7a81s86pBGj7rzmC8WuwVh3M4XciWxHh3q/Wq5XGxIwzu+oPEUiNRzqDDYmK83YrqUWmpJ2im91Wa3WGzFm7Lbr7+e75YrGFeshHQnZ3Jt0q42L+bzBXQZApsfOQUl5aBxhaZX9nOBDbCe4pJ68W2+2MCekP9+vMYkmpQTBfvtbrvguNRJleSJdtvgbq5sF1vCqhV38GcTPFFvW9kr2+WWf2RNlwyL0pB2m/lyCUe6Ikk0ZiKjDmB3G+hoFvw3D3bMg0WHf7dU9hvYjXJvB3R5tmjHPdvlbrdW+A/WqBN50YYJynyz2634nTugzAhH2xigLW2UjYBRc9ecc7Tdwgqti+wX3MPKlvxOlOONvbJf7wVE7t1SPNEuza7hqEPZEtY/RKEn5pCinalV4MB6uebfE3dJUkV5/GAz36xW8zX3QK5b+jE68DDSn+9W8H+FgScn7KPtsWCgv1S2G9Gwa5n1aCe+9vPlZjffc48XumUypB1jwRLfKkvC2qYo9FFv7LvFXlnDpsp9yrFTWkNas1nACE1R1tzjmo4ZH6lXAza71Xo733BbGOqR5452xWi7U9BmPO5efmAiPer9hcp+t9wQ9vaJoHU+Oxtl8LlazzebFWEn8xgVVMmaR7nAvllv0FavcZpLQ1Y+Sgq7FQzpBAzraTNAUjb77Q4O7pdLwv6ZsXgMaSOThbJY7Lfz7Up0vZzL2Ep9Una+WKx2W+49+bBMrdSbCrfL7XLFb/vPkDyJtLHWbrefK3P+0zA9M0xShy/zOTqDueXeaIYmlqT2Buv9fL3a8ztTyCC9I/WU/g7Gmhv+K5t9snFST6ft1/OtsuIec/ZP90ltcfs1jDZXS+5Li4PSe9KOi7fKZrNc8p+27Zx4mHb2bY32a60W3KMcyszGtMNk2FrQ3mvucXP31Mm0u7XX69WWtJedEQEDmnly5ZiqP2qOA6zycmT6Vc+mvV/sVsvVcs8tgjkP3gCB7pte6PqqZlmursG/+h6zQQNJZb0UyaS0oJpVQ7+Z0f1uv1Q4pjTphD1Na9Vv6Lhdr5a7Db/tX40MzMHFP9koixUcvs+5uaDzxU9sBL0qAY5H9rsd4fgrj0Qumm57/fY+rJYLtMeRW3FjMC0QACfouakRnaFFh0iFIH0ytH4JATYLdBp/zS8NFZbIJa73fiHXfLea77crfl4CA5rVfM9lE9g1KuuNGKhx1fcbDq7geAMdXePW6MlZWqziylDaiYbVcrlarfktp5ETbvTeqrXabVbzBRwqxLk6768/fr65fnf98Df1/uHL++tb9fPd7eeru4frq/uL1xeQUSWTaKzgv1FW0EB7AsZ96OrfftN8E52rD9DXr9E/6AH0PxfxyUHLukHdAEKTfv06+wOdqns9+wKD2mAGC8lyI5SzIEmNCqmiW4RjAcFM8/VH2O3AL/WJbpmTp810PlXW6DPaAjk7oGz1yW/Zf6ea583eJcyD2RX8xgvALFP9KvvD+3a6TrTEJUiGOOsEsib7BWh+TSKq8ToKzQ9vvXoJxRf+Hk+KcYBdzHG9UEx7tau9bbh6IFMhQzw1jEle2HvjWyPQhpZRk5TihXxk4lygykD8PfkHNcf3SeLu0ZvP02Zy0AKAWCrT1WSprGb3eanfh5FhupMNmV8QBupBQ1dfO8Y/mpaUFfADNjuu5dHcJP8OOz/Y1f3b1bsH9f72y927uL978+dn2/op7Trffr1YTOdfL34Cju4apnOCX3x5+DDZfb34889fnSzbd5rl23YNYL09k+E74ZIm+L74Cb4Ne3ZIEdYPeJtHCSgjN0rIfXQtA/g/OZqNfkwS+KS/oV9hMWe/kdNg/RT55tuG+njv6snJjNmDrz1ppjX7ADv5EATh7GxqrVmjeujF8skzN9BNy0KjvlL2IwZwWnV0gxf6APADVpHeBKkpb9hgNE2Cm4AQk60PRkGU2gTh4Gq+kS1cskTRJLjZTky2hmF2UBpPNavBd5elapLQZgBJ8neU7sPQDZ0tjkbZTXAaEsoNhtIgtwlGS0q5wXBa5DfBaswuNxhQo+SOUJK7QDkiqiloBPasrNWjpQWPavAYhYb73clKmSW6LloaPQ0MAZi6GlxeovbNLIkhSPFEmtqmFFBgPxf5A/MnKiRqaQV7cuiSsTAvxTKhCp7LX68+PdxP7m8uf5naxmA4VXHn+670Uqb8zsCByhvlnu+4KjkWh4Mgiu2OIUmyyANGIvkcklJmMzYASgLP6cXydrHRjInsppsZa0xkg+5KbsXBiivyiFrvHq7Ud1laRRZ86wKbXTchmyOD0iaJbQzZmtI5DsfRKJoOC5MyaRTdhKWW1nE4hprIbrqZ1EVNZGuwytTtkaR2RsCkAEhSWxHUEzoyBFIX3g0PKa0ja1gkHT3RcSg0ko5usyNM21SjaCKWSubHgeor0oga4XPTdGbQRHcMDlRZFdc+MmiaC24YKWBrlthggfhY6YnaM+/jyQLsidoz9ybE5jo32iGoPFh79OrD3VL58KvyvvZgXWp8oyPhuapphtCEI0/N1w0G2CTlInBSOLMS/1lOcJbgnxHhzVpJxbdNSMuJgK5OqTIybKzoaye+47O9pokrQwPcIsuSSUnMGjG2Vnn+Zr75RUZaOTgaPoM6L8508E6vA5tD5CeHvKXkk6OjY5TcKiQrowQdBSPdjqTlk2KjYIMm6aWlk4Gj4QM1OEdXXkoFPhpW2C5becnVYNJw9CxLXmYpOAo+QGI/Aaj9RJHBQ05COTwKTsfA1+X1FDk6CkYnT/fldec5OipGprxVlIGj5KN6rsRNCUNIwezxKHNrytFRMXqWmdAzLR9Tkdc3pNho2GgSR64ZOBo+uqY/AnkZ5fAoOH0DL4GuOdKSKuGjYGXphrSMUmx0bPyjzHwSdDSM0qM9chJKwVHyeT5o8o77ygB78ELbXkxH4ok8ElAansU5PjnpFfioWMX7fSVmleOjYSV1FGv1iGItmaNYiz6KtSG8g/ssLaUSPhpWnvZ4kHnyvwyQhlcgb5CeYqNg4+mOvAP3DBwNn6P97HkSh39lgDS8fHmDiRQbHRs1ME+OZknNqoyRgl2g+1qoP3qavIMqHCINNyB7b4UhpGEm8epGQL26EbwE+nHIxl7OhHJ4dJxkXnov4FFwknvE0We8Eck94Ij6jDjkXirss1KYpbeRklAGjoLPd2PQMQa+fDJw7XzsUsY3maiUcdFvx5SLDAle5/2YxK8JX5K+quZDQJmHz+8VNh2dsEcY32muha5tCmzL+K3yhfZqEdbOGZoCPSgOMlXdhhDdLq/qlhYE5tFMkoOMhbgBSgsDUyIKjVjaagE4kcA5I7zYM91tGCEnIDIgqLS5XHu7Rcfp2kcz4kx7B5yeOezA21Ckuf52rL7A7rmK0yd2wbWUKKFvOgLjIRxlob0Vp2UOSvUzDGamvL00tTASOFFVLc1M+6wt6KjFD8D3HVeF/8ZJhgzQeuKIFHBUY9SqTOEFU0OQ5Owk4apVbcfwrX6mzO8QiSV+Wdjho+xSC7/cKxAOFzWk7vBD8GyPhbaKoaNHGwltob0VJ9p+Y1lDTscOQ1rS3837jgU0U97q1dqHUul9AufHUrplMvB+SVYJcS4vuyoBZe7MgoBEP2HIWgeqhi+eSA9Nhlug6AY6TZUyOuwSjm7ATceLBMYzDbBzFB1NxP0GHPN3gUFtk5WUgHSDrvmnBNLo2DEknaKOTiHGOTMT5rjLlLPuu4yC0szGxl0GQuePxkZewtEJ+NiAu5dwct/5uObsdodbtPaxUWNIWsGbMnjN7HrUVrfZAH/ETrYMvXsva2b2NT5m4sJn70Exlje4Lbju2r2VUxEPzEbYu9RKGIrGRgLWqe6rL6LLL8awhTqrc+i6eELSu+mVk+OTO4+Pkp6MlHoZoLS219PsJLa4ZmPrNiDoOh1Rc0wj128+LCIBo213EnLp3OlLx4MAilkwkCZKZxoNpDJj0OKbOM4ovySzgqndoNM30tuuJOKQIurMIM4OIBeFDFJnDsVVZJIxwYHx7DEwCxbulyqFkN26WcFE1ark4tB4HPZcq5KLQnMakAYOQhMxdKLQmH6h3S/IRQQH1oPPWGtAHVk1Lw5183mxy6hvbDjv9pLdn89Cc4U2lEuCv+oDcYD9SgY6ou7FgjKdjTGOqpQGhDEjgepZArEYCuMomSUavcljJSkTcguqQWUd1KPBG5vF8+p1SqO5JYSg2mWUQfFcw6vdKTViw4vLAY9Eq7jYWVNxGwKj8WEhcIQCLJTnBYjj6TBJgF8QEQLfGSUAqVFpRtYhAim9Wb7neWxOjcC4DrZKJjFqvWa+DsfDrG2XL6dj07jLEsWbT1l7fml5BVF7U8Cu7BtrqrqNCs2qiIm/OZ7LIpA6g41nC8esYtxySNt4FRFlrUpBog6JmauKDcOPvLCrv2qyA/w+wsrVIMSi1u3ADFQHklafTD+Mxmg5NfpxiWtohy4RHdVdFXjTqKmShW0TNo5RvylnaWSus1NxdKhh8QcL2ridx8jOq6R3RbEJfjJpIxRjqjkvvRKSDvaAXwosD/wSIAoWPgg1/wRCNQiNMda+GtnUgVGwiuSqmYi+XuAoxvCfJOJQAOIZauZtUXzHkRHPes8Skg7hpTTATTrkNfcxNn4SINqWLw+HqCsDUzIKBDw0HFJvIRGLAhGzgMgGtuu/sJ0TwmWK9/+4/qwXqKNqb5L4O6rxAn+C4y4fIFVJsgwp2TUh7WD+FUFpegg5WJ5BR12XWWwmCbVz8KhrTbzP6lRd3brBSkF4rjvCJrBOdZRB68VJrpbVgrBH6zrJ6xwLcDyHAZI1yTSqY9Ai0+KTklAJHH1fB30uBAxfhwCc0HdHmPYlcuwGlFlIiF1d3jcibM+iR7Y1/N50YK/E+xAMQuxCsqQYDfDacy1WXxzL93ends73E1oS6WXV800Yeo6QsuAMzXaoVCspeFuwAPBUy3W9HqY+1rpzvawKGnWzOLcI3cJQcmr9GrIBDpHAhEf9Ki0H2aMpS9SGMYpncA5LE9sz2sNtaeTSSkOjGqb2UI9kOBKSKZB1iPIkrBoCKHZJ8GBMrJn1aKvfVB6UNNIB/1R7PoYrI+kwZskeT2NnefCXAHUZolRfE26/OA8yoo714fmuDoJA1fRxpk5JVVLHxHVSILfi0eoxGzeXkfRoT9LgH2yGUjCpY2LYIcC4Kb4khE2fUMgbowVnuosUlWU0HTxq8cI4aTZqFEiQ2i0Zfye710aqCqkAo+Z0iOSklOOiZiRhq8Fx8ez7Si11zEaXJxYvo6HyGxLAr8Jh1llEBrC0FzYdRSJLvLknejNTL1C0N9fkWVXz7aeNrZ50fXovA/gKIJ6NNC0t4Rae0k4bZ4Gir2G356M2fPOpFhLVTtYeohOrLDlQlBp8F7g/NWE4izUXp0dLMPjmL8kUCbMljG9+argEg+kZWf1RcxxgsTsjmwoUbx+F7vIZzBKcbqdJDRDovumFrq9qluXqGvxLFjJN2HgfKs0KUXgbKBVD6UxpCU63Ok1fEH7hXScaZ6+7Ix7ilqc6angGtLHx2ZzFxszrooRHbNyt2BxpabEhpZlPasqIxtL/iE1ZVSaZGkVTgip2MRywLfNwPoRrvRMI2Kqm2544c4hBx4ZQUn32Ghj4nOC5EAxj43xHFaRuRyNBTDW3AQSjAQQdAQo+kIdjbDx8V4Up1n9iIBs9ZwWipQvMB4UhTDW3AgQBcAKBN23gIAvtbUDtYCzHk2puA+j5Aq94wACmmtsAJpcZj4SxUN4GU/DsNIayeQa6AjK+dnwcjJnq1svQOgVsxCBEWLiWEIuvZCxUdwtCxsGY6+4ShIwDMdXcASDaduppAjcBVHGWAJyFiwaq45Uprr2tXEXf94w3oW7XPceGLDDNa6UJkTO4Vu1T8H3UuG12u44aPulr9jFyxnJHJe2tPRbEI3SfCQa0pL294kVeml2p9g53ZqfPqSfgAN8cq+arELqMOcdBCrr5TdFJE3CMjQkSyDDH7TlrGDoNlMfB2jj7Rhgoj4Mw1dx1oDwSyEJ7l4HyOCBTzR0Ajtt+cABdxvXj4Ew1dxjX60eBByQwjIXyjtMPo8FMlXeDOXLvXgfRbdZkHLTN+79IsyYjBaCp6tZZk/blniKb/vk1n9bplsBKN3IKdDAF+DwDbAGhZRCeXB4gOE4jA+4YsKVPi41/yIg7BULps5bQm4rIeDMMXfDCjkoFTmSPbscYkI7IJcDcFa3onp4MuGOXXzzth+IDvkboOBgKBkF0EB3CnCWB4enOQw70rZhLV9aMjJuIhA772NZ/DlBHy5HD7umsfZQ4/hz25oC+0wm6tj1EeGwkbHWyxDi7MQJD0TlCGxlxpz0d5ehoZLyNV9I0xDkjw+2ySwGPMEYGXKDoFSWMj76GhyJKkAI9BWY5SpxYzl0mGepfVK5M0nzju+YDrAPocZRId52jeYr8OBer6sLn0akUNtuZdZe/j8nKIdvoS+aT1UqKiOf2ZqSCd2zRkXR2/7zb/YbUHqZZ/YgX2sGFWMuXaPaw41jGwO3UsBxiMbyyxiQ8i5qJP2dmh2tuc2DJ02kKRV6BUAe8VQQc9pdVdXFoOWSiadOoKe9WN5wypXSASs6Mwu2gqf2srNWjpQWPavAYhYb7vXcCp1oyqLrodIjQKUsh4XUBrST1twTlefKeRloNvzYcZOSRGk5AFfBvFGeqIEtcQ10Fg7PzMe8249vUmnvNd+75HvPa0a3IAC2Ne+L5Lqqm8z46udhNtzTnpPKY8onlzxCjWQp7liOb1ZSfddAoH8HOVm2Px9amszhxzZ16ysp21oSpATwf6FoIDFWzTC0APIJJApM2BLNm8GkVubYHv+Sx4kyAW9fZCpDfdsdGfI17HDF44e9xAAKeeYQUBGy4vvaKRW1PaK1mCs9BQ5sddXu5FASsrG7W18njHzC/5Q0555m+PavLtfR4k5g6TH5Fynk9WcY4NvrK0gh6A3BCMtCOvYEcCZII+tAv/Q0ufZssV81YJ2P5YWoIwlqso7+6ipQOtTSgydYlEfT5QDNsMLWN3npKEgjyL3+9+vRwP0R+SQJBPkq8OMCUs9dTydjcUKbiPThqkQXD/J8s7QAs7Js44H4XLweaB9OC/hFNwfjGStlutdfzKfrfy/n6J/TVfK4c8q8W8GUPRtnVd209msL4aAqO/lKZHk+KkfyJ/jrMF/PjeqGY9moHX4eOuPo27OSngQlhBlP46zQINR3+i/nu15nvnqqTlbLYLvb7/UZZblcrZb3f7/Lw9g14jv258VkLH3/OK+HNDPs+fdZ2DWC9zpJHwLL7+c2s/l3i17Eyht+9mUG/BesqhH9f/P3/AXcTTAU==END_SIMPLICITY_STUDIO_METADATA