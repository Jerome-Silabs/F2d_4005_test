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
)

target_link_libraries(slc PUBLIC
    "-Wl,--start-group"
    "gcc"
    "c"
    "m"
    "nosys"
    "-Wl,--end-group"
)
target_compile_options(slc PUBLIC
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
    $<$<COMPILE_LANGUAGE:C>:-g>
    $<$<COMPILE_LANGUAGE:C>:--specs=nano.specs>
    $<$<COMPILE_LANGUAGE:C>:-fno-lto>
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
    $<$<COMPILE_LANGUAGE:CXX>:-g>
    $<$<COMPILE_LANGUAGE:CXX>:--specs=nano.specs>
    $<$<COMPILE_LANGUAGE:CXX>:-fno-lto>
    $<$<COMPILE_LANGUAGE:ASM>:-mcpu=cortex-m33>
    $<$<COMPILE_LANGUAGE:ASM>:-mthumb>
    $<$<COMPILE_LANGUAGE:ASM>:-mfpu=fpv5-sp-d16>
    $<$<COMPILE_LANGUAGE:ASM>:-mfloat-abi=hard>
    "$<$<COMPILE_LANGUAGE:ASM>:SHELL:-x assembler-with-cpp>"
)

set(post_build_command )
set_property(TARGET slc PROPERTY C_STANDARD 17)
set_property(TARGET slc PROPERTY CXX_STANDARD 17)
set_property(TARGET slc PROPERTY CXX_EXTENSIONS OFF)

target_link_options(slc INTERFACE
    -mcpu=cortex-m33
    -mthumb
    -mfpu=fpv5-sp-d16
    -mfloat-abi=hard
    "-T${CMAKE_CURRENT_LIST_DIR}/../autogen/linkerfile.ld"
    --specs=nano.specs
    -Wl,-Map=$<TARGET_FILE_DIR:f2d_segment_lcd>/f2d_segment_lcd.map
    "SHELL:-Wl,--wrap=_free_r -Wl,--wrap=_malloc_r -Wl,--wrap=_calloc_r -Wl,--wrap=_realloc_r"
    -fno-lto
    -Wl,--gc-sections
)

# BEGIN_SIMPLICITY_STUDIO_METADATA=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END_SIMPLICITY_STUDIO_METADATA