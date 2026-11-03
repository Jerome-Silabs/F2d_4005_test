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
    "../${COPIED_SDK_PATH}/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/startup_efr32fg2d.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/system_efr32fg2d.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/debug/src/sl_debug_swo.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/gpio/src/sl_gpio.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_burtc.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_cmu.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_emu.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_eusart.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_gpio.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_lcd.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_msc.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_prs.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_system.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/src/em_timer.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_eusart.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_gpio.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_prs.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_syscfg.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_sysrtc.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_sysrtc_subsystem.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/src/sl_hal_system.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager_hal_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager_init.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src/sl_clock_manager_init_hal_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_init/src/sl_device_init_dcdc_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_init/src/sl_device_init_emu_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/clocks/sl_device_clock_efr32xg2d.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/devices/sl_device_peripheral_hal_efr32xg2d.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/dma/sl_device_dma_s2.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_clock.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_dma.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_gpio.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/src/sl_device_peripheral.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.c"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.c"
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
    "../autogen/sl_event_handler.c"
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
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/clock_manager/src"
    "../${COPIED_SDK_PATH}/cmsis/Core/Include"
    "../${COPIED_SDK_PATH}/cmsis/Core/Include/m-profile"
    "../${COPIED_SDK_PATH}/cmsis/Core/Include/a-profile"
    "../${COPIED_SDK_PATH}/platform_core/hardware/driver/configuration_over_swo/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/debug/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/device_init/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/emlib/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/driver/gpio/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/peripheral/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/inc"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/src"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/interrupt_manager/inc/arm"
    "../${COPIED_SDK_PATH}/platform_core/platform/service/memory_manager/inc"
    "../${COPIED_SDK_PATH}/boards/hardware/driver/mx25_flash_shutdown/inc/sl_mx25_flash_shutdown_eusart"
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
    "SL_CODE_COMPONENT_GPIO=gpio"
    "SL_CODE_COMPONENT_HAL_COMMON=hal_common"
    "SL_CODE_COMPONENT_HAL_GPIO=hal_gpio"
    "SL_CODE_COMPONENT_HAL_SYSRTC=hal_sysrtc"
    "SL_CODE_COMPONENT_INTERRUPT_MANAGER=interrupt_manager"
    "CMSIS_NVIC_VIRTUAL=1"
    "CMSIS_NVIC_VIRTUAL_HEADER_FILE=\"cmsis_nvic_virtual.h\""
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

# BEGIN_SIMPLICITY_STUDIO_METADATA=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=END_SIMPLICITY_STUDIO_METADATA
