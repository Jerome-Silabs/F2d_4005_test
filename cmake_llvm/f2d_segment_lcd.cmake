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

# BEGIN_SIMPLICITY_STUDIO_METADATA=eJztfQlz3DiW5l9xaDsmuqedF/P22NWhsuVqzcqWVpKrp2M8waBIZIpjXstDlqqj//sCvEGCSYIEQHi25nApM8n3vg94eHi4Hv5xdnf56ebq8v3l/d/Vu/svHy6v1ZsPn+7O3py9/cuzbX39+uoJ+IHpOu++ni2m869n8Bvg6K5hOkf41Zf7j5Pd17O//PT161fnree7/w30ED7iaDaAP0f61HaNyALTAISRN33v2rbr3CSP3bhB+HNkWsb0oBhqAI42cELV0o2pZT3ZsSYo0AN++HKnw/9CeZmCs1gffAD+31sPynlAcu5C4P30doZ/joHN0hfjT694MGPAacYPXaS/d52DeRxY0gfXMoBfqNFjodgz2ZOmBYrnAkvVLVNNHldNJwinj7HWI3CAr4XAgA+FfgTiLy3T+RZ/c9CsAGTl0ibe1b+ptuZoR+CrbqCblqWFrp/q5Ksu9AHgpMhzv0MFmSI+OgILAC80bW4KHlzNN5Ds0HctbjVicpJsgIfoqAbfXW7yn0wdwFZhhqqhGzonNY+HZ5ezIZnQ+flAs1UQBZofqk+6a3NSZQPb9V8486ko8cER+mNeup6VtXqwtOBRDR6j0HC/O1kxcmowrj/Uab2dJR1C+SvT0a3IADda+Ag/Rr6JtIWRYbpvsk54lnUbM1Gdc6TfA9uDHQJg3AFqUejCYmvvAc9/ufh8fze5uzr/eWobsUIUooSmUy7seg10d68GOGiRFcZ+ZKqz1ZA4Vxs2BEMNtQdYrtwVPIbQCpjreIQKLBCkBs9UNIpqNEeHwjmUTSGcLXIzKRXX/cYW9u39hQpjfc91YDtjX9yZZFXXQs1yj6wVGLaWe31u9UpWwpgJeELFlJi9z1c44+LJgwlObbYmnxf+OLDjVsG4mjRi4GazLdoYc8MHPzzsLI5ufPTd1OrZK/cNgvLQQVgUlD7wCYSaAf3mWKEQfGiaajBB8D+90PO+6i7+yLbMAxNGtaZuhi9qYHxTlbmymW6mCrEOKq+iaPjg+nY8DiC80PJa4xsN732IB7ktbzW8e2dCjq5zpT0EnQQ0iLn4eLtUPv6ifKAQ0oTIjfyObEjScD8XQh8aeSo4+EvlcFSM1MFVB151m9b0b9AxotGU5sy8WWwMB2VxWGy01Xz7sNzDL7Fqzj/NkuqYlUp2lhfPLGE3IwKre9Q+lF+CENgSMibgoiVM8Ey9TOwy8WZsbCxn9DBfzA/rhWLaq13aW49X6inFWSM6JsaWS1c13fbkI53DYs02j8ekIpugYsz1IfI1W0K2OS72fENdTr4JLsZ8dTuSkG2KijFXtAQgIdkMFmu2EIVzcGUkXCBjzdnWoPRA900vdH0ZqdcAsi4Bz7Jk5J3CYswWSOm9ABfvlUwJyUg3B8aY8SHwdRn9V46LMd+jp/sydlA5LuZ8TRmrN4PFga3quVI2YQwbY96PBzlbcY6LOd9nOek+82BrKjJ6rBQVa66alOOHDBZrtrqmPwIZ+ebAGDP+Bl4CXXMkpFxCxpgzWimRj2+Kij1X/yAn2wQXa75wtCkj3RQWB7bPD5qMo/4yNE6s0SY105FyYpoEkXUpgAA4gYydVQkZc87xxnIpOefIWHOWdCxhcRpLWHKOJSw+YwlbM60H91lCwiVkrDl72uODnEtsZWisWQcyDqRSVIy5eroj45RPBos124P97HlShtllaKxZ+zIGXikq9lzVwDw6kJ+cnMvoGHMPdF8L9UdPk3HQjINjzRzI2ztj2FjzlnKFMeCywhi8BPrhKCPdHBh7xnJu9ymAMWYs65iR14gxknXIGPEaM8q6TYDXLoEnQ5OxBWewGLP9brgyeugMFhu2dnpyXx6iZUR8NurLQpUEjPtOfYoXOj3a7aF6zhWUQqffSRrT0alO0FQP5Gmha5tC/FjCcgYBzzC93SuZcE7eFNLj4NBTpUNw664BVN3SgsA8mLoWmq6Q1V+cRwOIAbxMKYg1ohhSY8CJhMyV4lWUaR2CHJYCEBOYVVp4rndYS0Eyx2gcmd6B6D3TEjPwqeHPNQ9j4AsJh6rofcqQh5ADK/RNR0jMimMv9A5Cb5nBCI02Vzus5LUwEjJJWy35TG8X9DSxXzXqAr7vuCr8N05HZ4BBp5jpQjhiodfwCCz8mu64OoiIKIyKcWDeUPSBPzB6Tvo4AYed08KGgGeY3qG+Hf0TgmdbPIeqdga+XjiHQu8g9GiTpWUFI+AvaR7eW4mHn6ll5u/7DeBhY+yfC0O3zJF7jyQjmYguIy2oGVSXh3qJZuqpHmJStfDFE9P3kYkU+tnQSfPnjUiohIANJdPxIiFxbQOhXD8jg3O/Acf8TcgQqcnmShDYkNL8Y2SXsvyNwQrDwCVubPCndCFhu6kL6BTLRZgFV2X9jE19PEZlCGw97HicSgiYUBqPCrtaMd0xm43Ljkjhxcbjg2EYTMsct4dIeBFAMCI2SnhSJsUuPjEzax6TDeVGE0HTPthdD0MGX6yChfLVE6Vs34LqrKS9cBwkSExssipYfdSEZI45xfcULhY9AUm2GigSVnMJGWPicpHlYs4SWjInI5bSfvuY7vABI6sJuJrDHc2S8mE4CRJrryAVS2aBl0QMCXCkC8jSC5OkichSPHHBiXRyeDlkXq6KZngTTCWihAiysEuxMOMWZ9OShVwGhhk7D/im9wh82LvLwhGH9OP1wFgrE+izK4WadktVNEzbvCzseiZkOd3mZSHXN51fIztBKc86keuZ6KyLP5OFIg6JA1Pxq9Ud+fZZxh7uxWNXR7ORrosjT86TPAu6kaKhnBNmVa+OQxNZ0tDtsitmlFla7ExApXQhgBkJjtASjZUzNN5SY0SzGjJYccqR7DFqIGUdYqJpjPG3W1UvCB6hE0C6q516Gc6Pt+eiduvyKG4pLld8ZFRFJF/bKO6tlGDupQAjtPoKtXn14UgYTAziF4SGwHcEB7w1ks2YGES8Jcmog7BEzzedrFIM0g84XVEyzpEsKOs9cCTSeTeUgVwe91ZGI7IxlPVmraGKZXiTL0scYZGwjSTL1W0TlzyGOyfQPYHqx/NxmH2OVa6pl6tiYWw/I9Org5HOjcem7EdeyMKX97PP6v3IrZfmdjQG3Q7MQHVg5ahPph9GYr1IrWBjm9DQaSsiLmH3p9auKq8CHb+UmlD9cKNnU7bSzbqzgcXb2ZZEHoRtY30anXye2Q1CH2g0zpBTcJ0hEVqJqc687koYGNhpKi277U4CYiUoDPn5INT8IwjVIDTE7txo5FmHxJBvJEttRuzr0rA1w3+Sgl0B5ccb/uSeRGRHnBVkFt2UMDAY8khAyWTLqeYWJaisAVejtnksGdhFrLiZ0pAjIGHJLvWCUvArsEgXyNrAdv0XeeaKcTwi+1Ncc9ar1vEMdy+4TNV4gT+ZOoy9EJQkdaNkvJswMmiwFUVpEsKx+Z/Axbz+s5h7dNKngDGvaZGeuVMVswkdKkXoua7Q7eqd6jUDxYWtLC24BRuHVnyU0XEXsH68waA0DiONxgX4i7S6JKNagsW+x4e9DHBQQAEBOqHvCl0IIrLvBlG6UN5zv0Oso0Xy/TP8d2knGDkV2CuRnhZTHjvaLCljAzA291ZUhYvvWbsT79+zNvoJkgLV8004/BCafO5EIbSDFLZyXG3DFgCearmux6kJit/pVK+HgmTdIPtve+rEX1ri/NyPAR4iIQmH+1V4Do+TA5LC82AFcAKhTNcINXgoNmME3PZHq5s0bK6hGT5AIBm5VDQLTAzGBlJVJwGOdEE/GqtpJk2czWviHqIQnsgt1ZvPfZQxMBibZ+LS8aAMzEpQWAzFq2IFtjicIRkLozr0fFcHQaBquujFFVI11tH8gFNzeUsbwWKyOaoyBg6tXQJm3JvCyBzraCTsYGHEHV+ZPH4fW2AR68MyrcUlJGUcDPqhQqDohJI1ciQww9seLjO7c1ySSqxAYs72IZKNbI6IOVepWieO6MeLMkp+ZhyXkF8RWMbB1N+NSqwKRLrONzKApb2M3/EmOEQ260Rj1qQL/cMdViJL1Xz7aWOrR12f3o1LqwLlx3NTae0IbMlpMabuqdA/XgPud4uc4ZtPHQNrQnajh+g4vmuIYajBdyHnd5LymsU6i4w7JQA/XuMp4AtoP1j55ZmgSgCk6wFRphH9UXMcYElg6wUYkdZeaC3ntCkBYZO3xwCB7pte6PqqZlmursG/xqfZhOoHbOmlShPY1kvFWsreUwLCxnpSgWkCNGkIlvAwSuYlQxXWkHD0AKPXZBMq6foqlP55/E5KVBb8tNKQusxf0+e8l8U3i0ojXi601MTpk4bLMXYBtmU+9Bu60Bl6pbaArWq67Ykw8ZhibNwlpb0vTYcyhM0EY8h7zPbWoet2JBx4qnMIbDACbMAAtrDUHzjyHmk+6uBF9UAY9B59Tw24pQvJto3hTnUOgg0C4ARCbmnGoRd6h8C3A/EuMdU5BLbnC7niF4Od6hwCO3gJQiAkWxKGvFA7BLyw1UUMe58VxBr0J0MTb+aZ0i7AhyVqZBDQCQi/k8JBgXdJ6fCATjTyXOvQgE408FTnQNjomJGnCdl6V0VfUt2bBJq+GaP8cb1D6kALAiAmdw7eYHO1w5qskAuYKg2W9m6lut0nBwyF23yudgh4X7MPkSPeUZb0Duq7gR8I2i2KwS/pHWY6vpAJ+Yrh+JSz7mTg6hE4wDfF205V+dBZCNH4wXA/Ly69HY68Ryq7JvBjxQo17YMnVEQz6DEvTZxQEY071cliQkU49ELv0AkV0dBTnQNhj9VacdVDZ4VEo091DpwV0g9CDtZiyAu1DKa0RgCfqh0OfrQop65++PycaA599m+T5+eEB/ipUmbzc/2WcotbPfut5w6a/gus9EiKEMdZUM1v+SmUD5jSSa5DFRYvk2kwCJxTSaIiTjKPwaFnKsdKb5sfh0WmfSgL2L2rwInsEdsHBoEBn1GZsOAgLl4i02AQOBWS/FBk4N1ICIfBiFcQPYgLD09Sw5CwYTc2p0FMSleJj8aGiIEdo/Fa1SkoDGxv7PbErhUJHnudYkQ7CBuU1WHIDkw82hSwp6FUatkNr5h+JtHuaDwG71wrx5ujsehxrXZjdDgaiaH7q/DobDQahX7mUdSYnGpIGEVRI3NixGTs2qGoExZTWW0/166E13zju+aDlm6P6RFtWL4H8xj58X0xqgvloHO24x8R0l2ePjYr6eywC7kUMutJsfx4R4YQcH4RY8dCTIPIFIu0R4gaf27+oVppDy4skaCx3pi191jPCMeaYC3GqtnnEE1KrrCo+HPW/HCdQ7qhRFJ6QQT7kLoDi6puqXc9V1Ez9SXkwkqdRU3t8FpnngmzAwGazJeSpnCxn5W1erC04FENHqPQcL+PkMiYkFC5DisdbDO7S4Gggqu3SHtRgto8NW0j6YZfeyXe+FHSzEtjFDydygmjyJK0UhuFZHcPSBK86XZgUsRu7136uO3S0a3IaHut4WV74vlubI+9+/OYoqpbmnNU2U6Ox5JnqExmKclZjndWU9u7M0dZ6Ha2antstyqfRI/rZB6v1Y7dJKVlAM8HuhYCQ9UsUwsA24EcgXGb7k7Mifbm2h78mu2eKwKBurbekHkcpmhETHmCogI4/C0Ok8Ez2+CWgBbX1N8ckB8QZAuZqj5g0dEK3V4uuUMtKzoNlGEnSPqq4mu97vlLfPe/gR7O0ldmzUItPd49rvYQXnm1m5Ise/0AZWURJ5QG4GgDJ0Rb+/uwI7x+Qhl6oqtZlurmsU2omvFOpvJ66CBI6GgOlLoqr1LUDKUiwusnlPlAM2wwtQ06JaXXTgg//+Xi8/1dJjxeike9NOoF/AgQNZ6Qhm53SM2UXhR4jr2XcaOFjz/luN7OsO9Lz5uJt0NfNxZCRUWXV2Ina+pm+KIGxjdVmSub6WaqNC0MfYgT7c3uTPiO61xpD8Hs4uPtUvn4i/JhlkfnvFGkV1PGo15muhpno/jzyTIe65YpXmE8oSROoat/K99ANpZqtqzrUQlX4bPSUJanGo2Dmr4rYPwNpZo3WZxpJulLx2kWqW400S62mPE8oAIJQ8XjlHRJsRCnm59CEtYjA993XBX+66Jrog0QCDWpLOEmf4X4Dk9xJvR4eHbHMV5Ms9CQwXRCaFCRF45DvK5+fPZoSlUgBDcI4fDKFlvuyaWA49R5RTfbCme5QCWuSGpXB4+lGq3kJr3NmAiKK8rFoSjdLSleqVCnh9/hNYpeoXyLm44qOm1N990P4ICiczggKqaePlz8/OUX9eLjp64v5LM0P88X84/rhXL5abXr+vLdlfr++sMF/OfTzfXni8/36t3f7+4vPsWzXE+aFcWzhPHuYAqRP1+f335QP59/usDk/Mv/jdzw336+/bCaz5Wfk0/UUm8vfiUIPZ8v6OT9Fcr62/ntRSr1w8XH8y9X9+rtR/Xn888f1N2mcxFWJN19ubm5vr2/U5VM2N1QSQxBZaL2i3VnUR//41r9eHvxf7BiX+7n8f+wtApluz1nbBUranmV5vD+6vr9/1Y/nX8+/+XiFlOBzTpRKchln9+fX13/ot7cXtzBz/1Bfrj49fL9hXpzcXt589eL2/MrDGg6D1DOEtFb0adz9f1fzz9/vqioKF/zNEQ4qaBLo+v+wn+5ubzGpCa3ffQV99fzuCI/XX/GhKKzFMQQhlJ0DW120GyY2CtYxDWx6OTXMLGwy7i9f18TnByP6S/68vP9xe3tl5t7olXUhk9dFb3/dHd5p36GLUb99fL2/gtqLX3fVP96cf7h4lb9eHlFcmrJUrsDm5/6ZPphhK5jHuqQPl18ur79O7FI8MFNfxU313+DnEgasHB5gFO9vsWLS493jPUOWa4uLm7uLz9VwJavPu8q+lL9+csljAP+dnn/V/Xq6tdqFGaZD77mv3zE90N0eagaPxEfclzYaDqp9MP5hPR06LrWtZfSQh8u44XL/NtppE/RJ+itTScuLjf+/tRjU92LqtUVgueJvVyK0H6oaD94T+tJUB2e8VFtuVqoag9mxbn51cXoLtqz7VenleebtAKgR2j7i2sATHuyCE2tPV6ybtGdPJP+5y6+tQtT/Yd8N0MUukfgzJIn0TrS1OpTJBSgbDMg7YSO1VyZQZirysCi5hFqfojQVVvJrFDBuRZR/uJ4xQtWJ/pvwKIuKTEYWqiNqd/RHFfVVejImGhHecTth1b1+WOs9VMYLWPNlOXu2maoHnzYY6ieG8dLY1S+q4JnHXijGZ+r+mFoiq541qzpdI/AONsn9Unz4lBFfE3rKvT3jhF3zuVgZVGdNeGh+/m5Qfuf/7zY8tf/XfMd0zkGU82yRij6XD14Dn1tTAAeMDQnNHU8YiTs0uNaCTBui5fKgzFgoCds87d4ow0+IDJ/4+wEWKumDXTiu9At8ATwRmCAgxZZ1TU1MgBb+wbigFbz7allPdlTGEQeQViF0PRcbbA0mSQ/vIMPwpjUAROABhRfX01s+Og7yrHUYHjhY2Q/4ADt9DsR6quDuYkNv3mXDukmxmIjCAZxYAfBoO8n8Pt3nQd5dR1Fr9COp3i2qf+aBKHxrmsndkqB59HAQRvtmzq1BFLnno05KFKEMzk47iT5diRIDQFfDKz8m0ibyqIytWk2ATohu2OnxLTMRAGjKq2sA1erUdTkb/E3oguJM55+ZVMP8SZ/S78brXz4YaIqo8bwZ3L9m/jS4YqGqlyaJ6AmB/TbpPhNdCGJg0ZVYqenDSeH7PcRS048RLq2eHrya3JAD0ziByb5A8Kb6Agg6Vpuw4hqchyhqfLDQlUmTZO6k0lyxuWdA77DHyfoual+GKGkBCFsnIg/8agobORJi6bnmpe8+q90DcbEa6TTDwbX0Q0lpNiGJLMgDtEWJYJ8SJV8Vm3Nq4TE1uvJJ81794c/Xn+5v/lyr364vP3T7A9/vLm9/veL9/doZ96fpvFbIuCOt6Cb7O2dmgaYpgvaVdDpljnXw6sSHPylcjgqxsN8MT+sF4pp17badiito940qUpfJqhOJ999WKswjgBARVmRyl/acKDo6rWvdfLXPsi+x0i1ofiX//V8/m/mwTHAAX6Lts2ov17c3l1ef45/+cMf48lw+NNnN4T/RgEctKUPTpKLDcyHeHdLVkyo6ICNdlOD1/BvzwJaAOI34389Ax3Ih3/dXb1HBYhEw5p8gjUK/9KjIHTtkgj4p2H6sJpd/wX+/d2M93lPoNvyXD+cZI8Ff4rRAscwD/FfVx/Uj1fnv9zBh//8DpUBVaHEntEKXcq34to46k1RM5Wh51b3CFvO72b3P8Ls6CwA0pwGpqU9BLG7C8ylEtuBboTTZBuf8RCZlhHveZoenWiar+U8aGlajpKhlMQVz06TB2BcdLC0IylP3O+GJKEh8fRf8E00Nzfxvz9P0iQxgxxZDzOGwyAKQ06fzkz5d0P+3ZC5GHLnqPnH7JF7FvV/pIWAbIF16JMF3E1bCehLmshxqBmcmIuSDSBhOmoMiH1Cm5xEp+AG21EDewVEc+qGj8C3ICkGhFvfIuaoPqXFBkEAmU8s4BzDx3fV43kCOl2qIi4///9nIdf8VPOkKnUje4YfcnET1NtO4sbL0i1IDZff6IdWnG76emRpvgE8GNYAR3/pt0lSHkZoMs6ozcF23+I4JKRnQKMYHlBUzdssHUD86dXbvzzbFno0yVIMH15M5/HLUIprwNgafvXl/uNk9/XsL4mAbL4xP8gV6VPbNSLYpAIQRmiRK96qeAfCMN5KelAMtZRmM250sQooyQN++HKnw/9CQflM5owfuEi/SR7pAatsEdX87ekiC8ldVB+dBla8Ty5szvVeyeU51X09S7mq+0l4hawBlm9evV9JeT4JnUJLsmDcPs5en6Uz6+rt9fX92Zuzf3w9u724Or+//PVCLf/09ewNxDn9evZP+M7d5aebq8v3l/d/V+/uv3y4vFY/XX/4cnVxBwX85z9QGlXbfYKDrrM3cWN7/fUsZXOR5BeFDfLNf/5X8fWdG/l68m12pVn9zp0iJe3r8kM6Snze9pNqOkFI+L10PF51A9204Nguzh7WIK/8fIiGME1Pxlmhyb8la8TBd7f5gTwpnmroht70XDkrVtMzWfqkNGWP+gT9UNOz+Nncjk/54Ig2WDQ93Jg8qOkN7Phu00PFsdnSE8ieElcQ22rmKt58+hR/+Qr6Gid4k34Lh+hfzx7D0Hszm33//j1zzbB0ZkEwy1wIiA/9wieL1vg1bXroS9OIP9dd0PsEFNEDoRc9w8Yk/YS8YZrkBXnC4JWnhSHwE33Tf0X/oqZetN6M1U9xyaToIG8k8Z+vhzbBbEU5yQw8ubs6/zlOW/y6+On2/kJ9D+Ni10HzDWkNNaxEl37JW3XaieT3guHPJC3XhmZgqKEGg60ujzyGsDchPPUIH7FAFWP6I3IMmgOZkzUUP9ffztiruhZqlnusP1JKC3FKEfmxmjTwhJQlbPy6FPzn2tu5J8iKoyag9kSzjNg3pQ35BLGW51vkn3gQ9xJNRWIm1e+632JsEjmI+3Qa8cd3EfD/p2lAZaLfpCnkVMUnEGpok6T8JY0liG8q9tIjr/NLHl7nVwq8broH4HXt8obXtfz9rxvvXnhdpJt/jSXJf028OYHwbSKeOvs58TLBYYKyS/2opZy8CHKYtFInKCJx44mbxdggGHLh3QkE7TfF9Hq5dOVQn/dLFwBRvl6+Oobu1ab7rfpKqd3xRSeo7fIpOmn4TUUn3mVwnzFr6fiV052lU11xMcv3eKmabrf5VkaKWiuSjZ4HWKJtBshMU6gL0aTbbW2TjR40VyBGEXzcObhidMGxEQyQ4l3PbpuPZqTSs9riDDaKgCDDSPpcIaoO0AGKMYyjp/tizD2O8UQpUtE2EyHaHg+iqgpNVApRZCpiLMLUBHlaU9f0RyBE1TfwEuhaWxjLRhcafwvS4x/EaIL9lDBFzw+amJ4wU4Zma01HUAhogXgOQpCueBVBjC5h/tYS5W9tzbQe3Gcxujzt8UHU4MAOxPh3T3fEdPbewX72PEHO0PPFeAqoRw3Mo6NZYvTBUYgW6o+eJqb3CoDI9hUIGowEMMw4tE3WMVMlaowvrhuJxPUj4oaNT4Ympp6+G64Q2yufvuSpz053i3DUkVytoubUOKhKlrhm8dHZyCupYj+Hmqmqkuql6dTFg/Vv+xVccd0wmlhGm0/7tsmKpNC1zZ6NDpf00Lqg1kkMKiO0BBEE5gGOe8P2NZWOYtEnRpK6LBR1lOX3bLO4HOBEPSNiXE6AdrIzERRqYcTE1IPQN1tX9bpIMpmbVrrKkzbGIa4jXy+K9wuiNJs2C3lJdbIQlFQCC0loesmyeq6LVa9HxjZS9qtLTGQKshA5CCV+u3C2xSv9ahjak6IHBQOnNRRrMGp87E7rvRrTqMfkUkpZzZZEs6rbkmhi8QzRk10njBT0X4AoC0vRdtix0iAsv9EZhZ39V55xMQPiGUzQgOXcipyenRcmpfeSb1WKmhx5ZiFsQBxUEdQ3dKmJUeMTDX2jUExc77VUXMqAIS9BELva6+8CMDG9F15wKUNm6DFJvedZq1LYlXTvyUtMiq/ZKLkkA0lD5suqguCQl5kghm13wOQZJqf/LBIuptOGvlZJKKAZ3hWgXjvrbgf02qmYpJccLgeRGi4FsJGS+OzhgoZGRqkY5GMZSEl97HBJyMcOl4Lc4nApqQ8aLihxGcPlxC6jl5jirtq4tRcfBy07tEkd1M9VhKMjhFBw74iXLG5ICEWW2D/2Icvrv1eDLK93xNAoLp7WYyp0SBTRKJGVlWMSOVh4KjiIHobEQI2yuUgcFl6VJKfD/lLTHOruShL7d5lkeXHTZCivd69FFpe2IrYSe0dkpySWjJ2t7N4SA+DHy3K6ZeaLIJbZz7zJslTNP0Z26TgyG6npIWOmMk3Hi3q6uAaJofsNOOZvPQflTUJfvL7LlmWJ2SIHrO7BplPIKlU3S6lZdbOUmVQ3U4k93W6DuNx6GAk1WbfHslhGjQcT2TPALOSVMoMULaj0JW/5Xc619lBi8mORm19Z/kD7a5Of9GIKdzUdDvSyUcKNkFkvOPaVX1WSMRqmqZQ/p1gqxlPqsFOQLxxXcvYMrZNUYFZecTkFJU1JwcX7l557719qUJZ8LGsrzUPEAwk+am2tpBKtqjIuRNwY4hJkYghk+b1nGTpJ7z8p0kl875NUnaQX5iRECYs4tqIKb/aJKbE0VVx+71FxJ+n9B/GdxJcqe5iSIktSeWMKk8ikLLu0q4NJVHJa9sBpj2YlZiWtFMpgM7S9lTPO5VNWpe+YSzd5ic8mNcrSB1VAm3QmgRpBCV5CjOo5luJHXohVh4b29MVZPhz4lPpk+mHERxNKBVb9gbWetI5qP6iDtmG26TOZE0tTpuXlln7mI3XQ6k6r8Ii1aJNPcRRikY81/Cde0hkWSGbuWXkMs+4GqVlx8BE+ZPmiVbgPQs0/glANQmNoONSoJBqMH8++mqf6wr4dZjFdNKRZXzkoMuuaQuCEaYrZDhng6JRmicrw8mNZQ0QNqvHiaDbsQ32AXksOJPDX6qHU4mLUqOl2U/7aUlMUoSjxEBxUVa2eg43XGhaLCsLSsGauAvtyGJN2+cmJDfZaTH40UH1kR2Pq+a5ZV8opbcBecVNlEpmpnm8+oby3jMszTgiuWq7r1S2QMcMTqlJjFKiQxaCyRWO1IpnUIPKumlmkKoV/M1jAapKauj72wtMUuaqm9z9SWJWfdT55kQyq3CapWZEwF14pEobyTeYVml0iUByCzb5hLNnkITo/6plLHljYzZLTfaK9dyp11jFkO1RnJTwKy6woGVbLkQEs7SUzy+QTE4lpgaQSBxUBSaKKshFvbBVdbHQnUS74/KqGu/ij9KngydnfpSnOThdAyV+exSUGxY1Ns9pVTNKUesvNVvKXtzQl+T4ei6Qybtwg/Dm+ee33Yh1WrNIU6H+dvT7TXc8ExkfTAkF6KVl+e1r62Ov85rcbLXyMy67lhin4huubR9PRrPyV+Nv0xCD8YvE6loLmLNGn/W6/VVbb7SKu5DKCrJqrECh74xM5feigThYLZbFdbFaLPS+slBtPKIt6td0r++18r/CG3yEEpy365Xa/X+znm7Vw7A1xKx2B9Xq1Xm+42Xi/0QMdBWU+3ywXq918NzqL8jiLth7mOwXWxWZ0Dv0bw2Kt7PdzRdmsBJJoGv/TuqD5arXebpbioRMmGCh90G6z2s75WU7jKXRaV7nZr+YLZTnn5uYbTj3Tdvyb3Xq5VBRuTrHxNDSl39su1ovlYs6t52lM0kNZoJv1frNe79ZigBZHemm911LZbGBxioE5wFcpaxh0KFtuOLsf8aX2AMv9ZrVbLceBXj1ETFnsy72ibDew9McA3wvyErW85WLNLTDqmEiB1kzm89VyudyuuXUUdKkaaEOJ1XIz363nSwHo2w8PU5a9slgtFqu9IsRmmg5TU2Jer7bKcrHfbmuQW+cKyNeMU/bDi6WyXcGmNqfXf+LKbNpGs91tl8p6uxpUCv0sfrdXNouFMu+huvkidFrDncMYeDXfbnqAaL9pnRLMdrff7vfKqh6Tt2I5dZM79bTQYr/erhfr+rRQA4wuk+o9cKyWyhzah9K5ODpcJ06JAQ5MV/PlfF8P6vtAyK8rpy2JtQIjYWW171sS+PXetM10vUTKlc4tpOW+deqpst18s1nvCAEUrf5ezWEDx/hwCLqt98ut6iu3kdMX/WKzWa2hg+6hW226rJ7WQW4W2+V8R5jPbodAvuW+nxWst/PlarEihEd9cfR0jjCeX2z2c2rnCHGAJ1Qd2d31vRrjHM0wwFirjyfA1febqttt5tvtVqmHee3q8+5ykDdaLVfzPYpZWCDoZYrLzR4GjutdHwvIEcR7moba4na/3G83q+2g2oiRpBHMsEa63UDjWO32fRx1C5xew1g0M7OY97LV6p7LIU0Gdd4wkqGGYZnON+Cjy7qnltFvgne/3y+2i/oAg8tSZHEpCLVvn+83ym6jcFuHPHHNBB3WzXoL/f+G36x58x0dtKHDfr9b7Ze8657uIhzaEfpivYGGwZsD6eIL6inK7X4OrXgtCmvptg/acB46xSXsM7ivPBPTvtGOiGHAsYJDYu5L/CfSoFH3yksYI673/LclnMxaRztLvdqulAVhoMEXczmxF3WvsdzBvlUhjEs52waed496mXAF3dqKED3yRV3NzEYb9M5389We3+JRhzR61J3HfLHYLQjjdr6QK4n16FDvV8vlYkMa3vEFjadApJ5DhcHGfL0R06XUUkvSTumtNrvFYivelN1+/fV8t1zBuGIlpDs5kWuTdrV5MZ8voMsQ2PzIKSgpB40rNL2ynwtsgPUUl9SLb/PFBvaE/PfjNSbRpJwo2G932wXHpU6qJE+02wZ3c2W72BJWrbiDP5ngiXrbyl7ZLrf8I2u6ZFiUhrTbzJdLONIVSaIxExl1ALvbQEez4L95sGMeLDr8u6Wy38BulHs7oMuzRTvu2S53u7XCf7BGnciLNkxQ5pvdbsXv3AFlRjjaxgBtaaNsBIyau+aco+0WVmhdZL/gHla25HeiHG/slf16LyBy75biiXZpdg1HHcqWsP4hCj0xhxTtTK0CB9bLNf+euEuSKsrjB5v5ZrWar7kHct3Sj9GBh5H+fLeC/ysMPDlhH22PBQP9pbLdiIZdy6xHO/G1ny83u/mee7zQLZMh7RgLlvhWWRLWNkWhj3pj3y32yho2Ve5Tjp3SGtKazQJGaIqy5h7XdMz4SL0asNmt1tv5htvCUI88d7QrRtudgjbjcffyAxPpUe8vVPa75Yawt08ErdPZ2SiDz9V6vtmsCDuZx6igStY8ygX2zXqDtnqN01wasvJRUtitYEgnYFhPmwGSstlvd3Bwv1wS9s+MxWNIG5kslMViv51vV6Lr5VTGVuqTsvPFYrXbcu/Jh2Vqpd5UuF1ulyt+23+G5EmkjbV2u/1cmfOfhumZYZI6fJnP0RnMLfdGMzSxJLU3WO/n69We35lCBukdqaf0dzDW3PBf2eyTjZN6Om2/nm+VFfeYs3+6T2qL269htLlacl9aHJTek3ZcvFU2m+WS/7Rt58TDtLNva7Rfa7XgHuVQZjamHSbD1oL2XnOPm7unTqbdrb1er7akveyMCBjQzJMrx1T9UXMcYJWXI9Ovejbt/WK3Wq6We24RzGnwBgh03/RC11c1y3J1Df7V95gNGkgq66VIJqUF1awa+s2M7nf7pcIxpUkn7Glaq35Dx+16tdxt+G3/amRgDi7+yUZZrODwfc7NBZ0ufmIj6FUJcDyy3+0Ix195JHLRdNvrt/dhtVygPY7cihuDaYEAOEHPTY3oDC06RCoE6ZOh9UsIsFmg0/hrfmmosEQucb33C7nmu9V8v13x8xIY0Kzmey6bwK5RWW/EQI2rvt9wcAXHG+joGrdGT87SYhVXhtJONKyWy9VqzW85jZxwo/dWrdVus5ov4FAhztV5d/np5ury/eX939W7+y8fLq/Vm9vrm4vb+8uLu7M3Z5BRJZNorOAfKCtooD0B4y509W+/ar6JztUH6Os36B/0APqfs/jkoGVdoW4AoUm/fpP9gU7VvZl9gUFtMIOFZLkRylmQpEaFVNEtwrGAYKb5+iPsduCX+kS3zMnTZjqfKmv0GW2BnD2gbPXJb9l/p5rnzd4nzIPZBfzGC8AsU/06+8P7drxMtMQlSIY46wSyJvsFaH5NIqrxOgrND6+9egnFF/4ejorxALuYw3qhmPZqV3vbcPVApkKGeGoYk7ywd8a3RqANLaMmKcUL+cjEuUCVgfhn8g9qjh+SxN2/N5/fm8/vzYey+fwTdlSwW/r3i/f36t31l9v3cd/09i/PtvUq7ebefT1bTOdfz14BR3cN0znCL77cf5zsvp795aevTpaZO83IbbsGsN6dyMZ9F0ZoG1mSjPvsFXwb9sLhyx2sA/Au79FR9myUPPvgWgbwXzmajX5Mku2kv6FfYVFmv5FTVr2KfPNdQ5l/cPXkFMXs3teeNNOafYQdcgiCcHYyDdasUT26vD6b6HID3bQsNEIrZSpiAKdVRzd4oQ8AP2AV6U2QmnJ8DUbTJLgJCDEx+mAURKlNEB5czTeyRUaWKJoEN9uJydYwzA5K42lhNfjuslRNEtoMIEnUjlJzGLqhs8XRKLsJTkPyt8FQGuQ2wWhJ/zYYTov8JliNmeAGA2qU3BFKcm8nR0Q1BY3AnpW1erC04FENHqPQcL87WSmzRNdFS6OngSEAU1eDy0vUvp0lMQQpnkjT0JQCCuznItdf/kSFRC0FYE8OXbIL5qVYJlTBc/7Lxef7u8nd1fnPU9sYDKcq7nTflV6glN/vN1B5o9zTHVclH+JwEESx3TEkCRF5wEgkn0JSykLGBkBJ4Cm9WI4tNpoxkd10M2ONiWzQXcmDOFhxRR5R6+39hfo+S4HIgm9dYLPrJmReZFDaJLGNIVtT6sXhOBpF02FhUiaNopuw1FIwDsdQE9lNN5O6qIlsDVaZuj2S1M4ImBQASWorgnryRYZA6sK74SGlYGQNi6SjJzoOhUbS0W12hGmbahRNxFLJ0jhQfUUaUSN8bprODJroPsCBKqvi2kcGTfO9DSMFbH0RGywQHys9UXvmQzxZgD1Re+bOhNhc50p7CCoP1h69+Hi7VD7+onyoPViXGt++SHiuapohNOHIU/P5/wE2SblgmxTOrMR/lhOcJfhnRHizVlLxzRDSciKgq1OqjAwbK/rSiW/fbK9p4grPALfIsmRSErNGjK1Vnr+Zb1SRkVYOjobPoM6LMx280+vA5iHykwPZUvLJ0dExSm4AkpVRgo6CkW5H0vJJsVGwQZP00tLJwNHwgRqcgysvpQIfDStsR6y85GowaTh6liUvsxQcBR8gsZ8A1H6iyLYhJ6EcHgWnQ+Dr8nqKHB0Fo6On+/K68xwdFSNT3irKwFHyUT1X4qaEIaRg9niQuTXl6KgYPctM6JmWj6nI6xtSbDRsNIkj1wwcDR9d0x+BvIxyeBScvoGXQNccaUmV8FGwsnRDWkYpNjo2/kFmPgk6GkbpMRw5CaXgKPk8P2jyjvvKAHvwQtteTEfiiTwSUBqexZk7OekV+KhY5bfXS8oqx0fDSuoo1uoRxVoyR7EWfRRrQ3gP7rO0lEr4aFh52uODzJP/ZYA0vAJ5g/QUGwUbT3fkHbhn4Gj4HOxnz5M4/CsDpOHlyxtMpNjo2KiBeXQ0S2pWZYwU7ALd10L90dPkHVThEGm4Adl7KwwhDTOJVzcC6tWN4CXQD0M29nImlMOj4yTz0nsBj4KT3COOPuONSO4BR9RnxCH3UmGflcIsFY2UhDJwFHy+G4OOMfDlk4Fr52OXsrPJRKWMi347plxkSPA678ckfk34kvRVNR8CyhJ8eq+w6eiEPcL4TnMtdG1TYFvGb4AvtFeLsHbO0BToQXGQqeo2hOgmeFW3tCAwD2aSAGQsxA1QWhiYElFoxNJWC8CJBM4Z4cWe6W7DCDkBkQFBpc3l2tstOk6tPpoRZ9o74PTMYQfehiLN9bdj9QV2z1WcPrELrqVECX3TERgP4SgL7a04LXNQqp9hMDPl7aWphZHAiapqaWbaZ21BRy1+AL7vuCr8N04yZIDWE0ekgKMao1ZlCi+YGoIkvyYJV61qO4Zv9TNlfodILPHLwg4fZRdQ+OVegXC4qCF1hx+CZ3sstFUMHT3aSGgL7a040fYbyxpyOnYY0pL+bt53LKCZ8lav1j6USnP/nx5L6ZbJwPslWSXEubzsWgOUJjALAhL9hCFrHagavngiPTQZboGiG+g0VcrosEs4ugE3HS8SGM80wM5RdDQR9xtwzN8EBrVNVlIC0g265h8TSKNjx5B0ijo6hRinzEyY4y5TzrrvMgpKMxsbdxkInT8aG3kJRyfgYwPuXsLJ3eTjmrPbHW7R2sdGjSFpBW/K4DWzq0xb3WYD/BE72TL07r2smdnX+JiJC5+9B8VY3uC24Lpr91ZORTwwG2HvUithKBobCVinuq++iC6qGMMW6qxOoeviCUnvptdDjk/uND5KejJS6mWA0tpeT7OT2OKaja3bgKDrdETNMY1cv/mwiASMtt1JyKVzpy8dDwIoZsFAmiidaTSQyoxBi2/iOKP8QssKpnaDTt9Ib6aSiEOKqDODODuAXBQySJ05FNeGScYEB8azx8AsWLhfqhRCdkNmBRNVq5KLQ+Nx2FOtSi4KzWlAGjgITcTQiUJj+oV2vyAXERxYDz5jrQF1ZNW8ONTN58Uuo76x4bTbS3Z/PgvNFdpQLgn+qg/EAfYrGeiIuhcLynQ2xjiqUhoQxowEqmcJxGIojKNklmj0Jo+VpEzILagGlXVQjwZvbBbPq9cpjeaWEIJql1EGxXMNr3an1IgNLy4HPBKt4mJnTcVtCIzGh4XAEQqwUJ4XII6nwyQBfkFECHxnlACkRqUZWYcIpPRm+U7msTk1AuM62CqZxKj1mvk6HA+ztl2+nI5N4y5LFG8+Ze35BeMVRO1NAbuyb6yp6jYqNKsiJv7meC6LQOoENp4tHLOKccshbeNVRJS1KgWJOiRmrio2DD/ywq7+qskO8PsIK1eDEItatwMzUB1IWn0y/TAao+XU6MclrqEdukR0VHdV4E2jpkoWtk3YOEb9ppylkbnOTsXRoYbFHyxo43YaIzuvkt4VxSb4yaSNUIyp5rz0Skg62AN+KbA88EuAKFj4INT8IwjVIDTGWPtqZFMHRsEqkqtmIvp6gaMYw3+SiEMBiGeombdF8R1HRjzrPUtIOoSX0gA36ZDX3MfY+EmAaFu+PByirgxMySgQ8NBwSL2FRCwKRMwCIhvYrv/Cdk4Ilyne/+P6s16gjqq9SeLvqMYL/AmOu3yAVCXJMqRk14S0g/lXBKXpIeRgeQIddV1msZkk1E7Bo6418T6rU3V16wYrBeG57gibwDrVUQatFye5WlYLwh6t6yivcyzA8RwGSNYk06iOQYtMi09KQiVw9H0d9LkQMHwdAnBC3x1h2pfIsRtQZiEhdnV534iwPYse2dbwe9OBvRLvQzAIsQvJkmI0wGvPtVh9cSzf353aKd9PaEmkl1XPN2HoOULKghM026FSraTgbcECwFMt1/V6mPpY6871sipo1M3i1CJ0C0PJqfVryAZ4iAQmPOpXaTnIHk1ZojaMUTyBc1ia2J7RHm5LI5dWGhrVMLWHeiTDkZBMgaxDlCdh1RBAsUuCB2NizaxHW/2m8qCkkQ74p9rzMVwZSYcxS/Z4GjvLg78EqMsQpfqacPvFeZARdawPz3d1EASqpo8zdUqqkjomrpMCuRWPVo/ZuLmMpEd7kgb/YDOUgkkdE8MOAcZN8SUhbPqEQt4YLTjTXaSoLKPp4FGLF8ZJs1GjQILUbsn4O9m9NlJVSAUYNaeHSE5KOS5qRhK2GhwXz76v1FLHbHR5YvEyGiq/IQH8KhxmnUVkAEt7YdNRJLLEm3uiNzP1AkV7c02eVTXfftrY6lHXp3cygK8A4tlI09ISbuEp7bRxFij6GnZ7PmrDN59qIVHtZO1DdGSVJQeKUoPvAvenJgxnsebi9GgJBt/8JZkiYbaE8c1PDZdgMD0jqz9qjgMsdmdkU4Hi7aPQXT6DWYLT7TSpAQLdN73Q9VXNslxdg3/JQqYJG+9DpVkhCm8DpWIonSktwelWp+kLwi+860Tj5HV3xEPc8lRHDc+ANjY+m5PYmHldlPCIjbsVmyMtLTakNPNJTRnRWPofsSmryiRTo2hKUMUuhgO2ZT6cDuFa7wQCtqrptifOHGLQsSGUVJ+8BgY+J3guBMPYON9RBanb0UgQU81tAMFoAEFHgIIP5OEYGw/fVWGK9Z8YyEbPWYFo6QLzQWEIU82tAEEAnEDgTRs4yEJ7G1A7GMvxpJrbAHq+wCseMICp5jaAyWXGI2EslLfBFDw7jaFsnoGugIyvHR8HY6a69TK0TgEbMQgRFq4lxOIrGQvV3YKQcTDmursEIeNATDV3AIi2nXqawE0AVZwlACfhooHqeGWKa28rV9H3PeNNqNt1z7EhC0zzWmlC5AyuVfsUfB81bpvdrqOGT/qafYicsdxRSXtrjwXxCN1nggEtaW+veJGXZleqvcOd2elz6hE4wDfHqvkqhC5jznGQgm5+U3TSBBxjY4IEMsxxe84ahk4D5XGwNs6+EQbK4yBMNXcdKI8EstDeZaA8DshUcweA47YfHECXcf04OFPNHcb1+kHgAQkMY6G84/TDaDBT5d1gjty710F0mzUZB23z/i/SrMlIAWiqunXWpH25p8imf3rNp3W6JbDSjZwCHUwBPs8AW0BoGYQnlwcIjtPIgDsGbOnTYuMfMuJOgVD6rCX0piIy3gxDF7ywo1KBE9mj2zEGpCNyCTB3RSu6pycD7tjlF0/7ofiArxE6DoaCQRA9iA5hTpLA8HTnIQf6VsylK2tGxk1EQod9bOs/Baij5chh93TWPkocfwp7c0Df6QRd2x4iPDYStjpZYpzdGIGh6ByhjYy4056OcnQ0Mt7GK2ka4pyR4XbZpYBHGCMDLlD0ihLGR1/DQxElSIGeArMcJU4s5y6TDPUvKlcmab7xXfMB1gH0OEqku87BPEZ+nItVdeHz6FQKm+3Musvfx2TlkG30JfPJaiVFxHN7M1LBO7boSDq7f97tfkNqD9OsfsQL7cGFWMuXaPaw41jGwO3UsBxiMbyyxiQ8i5qJP2dmh2tuc2DJ02kKRV6BUAe8VQQc9pdVdXFoOWSiadOoKe9WN5wypXSASs6Mwu2gqf2srNWDpQWPavAYhYb7vXcCp1oyqLrodIjQKUsh4XUBrST1twTlefKeRloNvzYcZOSRGk5AFfBvFCeqIEtcQ10Fg7PzMe8249vUmnvN9+7pHvPS0a3IAC2Ne+L5Lqqm0z46udhNtzTnqPKY8onlzxCjWQp7liOb1ZSfdNAoH8HOVm2Px9amkzhxzZ16ysp21oSpATwf6FoIDFWzTC0APIJJApM2BLNm8GkVubYHv+Sx4kyAW9fZCpDfdsdGfI17HDF44W9xAAKeeYQUBGy4vvaKRW1PaK1mCk9BQ5sddXu5FASsrG7W18njHzC/5Q0555m+PavLtfR4k5g6TH5Fymk9WcY4NvrK0gh6A3BEMtCOvYEcCZII+tAv/Q0ufZssV81YJ2P5YWoIwlqso7+6ipQOtTSgydYlEfT5QDNsMLWN3npKEgjyz3+5+Hx/N0R+SQJBPkq8OMCUs9dTydjcUKbiAzhokQXD/FeW9gAs7Js44H4fLweaD6YF/SOagvGNlbLdam/mU/S/5/P1K/TVfK485F8t4MsejLKr79p6NIXx0RQc/KUyPRwVI/kT/fUwX8wP64Vi2qsdfB064urbsJOfBiaEGUzhr9Mg1HT4L+a732S+e6pOVspiu9jv95tJHtW+Bc+xGzdutPDxp7zs386w79NnbdcA1pssZwQssp/ezurfJe4cK1r43dsZdFewikL499k//x/nyyrr=END_SIMPLICITY_STUDIO_METADATA