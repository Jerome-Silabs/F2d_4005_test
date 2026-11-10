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
    "../${COPIED_SDK_PATH}/platform_core/platform/service/udelay/src/sl_udelay_armv6m_iar.s"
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
)
target_compile_options(slc PUBLIC
    $<$<COMPILE_LANGUAGE:C>:--cpu=Cortex-M33>
    $<$<COMPILE_LANGUAGE:C>:--cpu_mode=thumb>
    $<$<COMPILE_LANGUAGE:C>:--fpu=VFPv5_sp>
    $<$<COMPILE_LANGUAGE:C>:--endian=little>
    $<$<COMPILE_LANGUAGE:C>:--cmse>
    $<$<COMPILE_LANGUAGE:C>:-Ohz>
    $<$<COMPILE_LANGUAGE:C>:--use_c++_inline>
    $<$<COMPILE_LANGUAGE:C>:--debug>
    $<$<COMPILE_LANGUAGE:C>:-e>
    $<$<COMPILE_LANGUAGE:CXX>:--cpu=Cortex-M33>
    $<$<COMPILE_LANGUAGE:CXX>:--cpu_mode=thumb>
    $<$<COMPILE_LANGUAGE:CXX>:--fpu=VFPv5_sp>
    $<$<COMPILE_LANGUAGE:CXX>:--endian=little>
    $<$<COMPILE_LANGUAGE:CXX>:--cmse>
    $<$<COMPILE_LANGUAGE:CXX>:-Ohz>
    $<$<COMPILE_LANGUAGE:CXX>:--debug>
    $<$<COMPILE_LANGUAGE:CXX>:-e>
    $<$<COMPILE_LANGUAGE:ASM>:--cpu=Cortex-M33>
    $<$<COMPILE_LANGUAGE:ASM>:--cpu_mode=thumb>
    $<$<COMPILE_LANGUAGE:ASM>:--fpu=VFPv5_sp>
    $<$<COMPILE_LANGUAGE:ASM>:--endian=little>
)

set(post_build_command )

target_link_options(slc INTERFACE
    --config ${CMAKE_CURRENT_LIST_DIR}/../autogen/linkerfile.icf
    --map "$<TARGET_FILE_DIR:f2d_segment_lcd>/f2d_segment_lcd.map"
)

# BEGIN_SIMPLICITY_STUDIO_METADATA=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END_SIMPLICITY_STUDIO_METADATA
