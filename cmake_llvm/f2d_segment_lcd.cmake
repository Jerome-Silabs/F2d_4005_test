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
    -fno-lto
    "SHELL:-Xlinker --gc-sections"
)

# BEGIN_SIMPLICITY_STUDIO_METADATA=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=END_SIMPLICITY_STUDIO_METADATA