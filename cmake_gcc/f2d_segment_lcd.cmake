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