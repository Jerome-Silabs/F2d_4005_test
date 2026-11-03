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
    "../${COPIED_SDK_PATH}/platform_core/platform/common/src/sl_syscalls.c"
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
    "../${COPIED_SDK_PATH}/platform_core/platform/service/udelay/src/sl_udelay_armv6m_gcc.S"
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
    -fno-lto
    -Wl,--gc-sections
)

# BEGIN_SIMPLICITY_STUDIO_METADATA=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END_SIMPLICITY_STUDIO_METADATA