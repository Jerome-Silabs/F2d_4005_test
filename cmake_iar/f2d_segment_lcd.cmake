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

# BEGIN_SIMPLICITY_STUDIO_METADATA=eJztfQlz3DqS5l9xKCY2ZratOli3134depL8WrO2pZXk19MxnmCwSFSJY17LQ5ZeR//3BUjwAAkWCRIE4Y3uw3ZVkZnflwASiSvx97OHm893n24ubx7/pj48fr26uVXvrj4/nL07e//nF9v69u3NM/AD03U+fDubT2bfzuA3wNFdw3SO8Kuvjx/Pt9/O/vzLt2/fnPee7/430EP4iKPZAP4c6RPbNSILTAIQRt7k0rVt17lLHrtzg/DXyLSMyUEx1AAcbeCEqqUbE1PzY0VQngf88PVBh39Dcan8s1gdfAD+770HxeyRmIcQeL+8n5KfY1xT/GL86c0QxPpTmg4HLtIvXedgHvvZ+eBaBvBzLXosk3gmfdK0QP5cYKm6ZarJ46rpBOHkKdZ6BA7wtRAY8KHQj0D8pWU63+NvDpoVgNQsTeJd/btqa452BL7qBrppWVro+ljnsOpCH4CBFHnuD6ggVTSMjsACwAtNezAFe1fzDSQ79F1rsBIxB5JsgH10VIMf7mDyn00dwFZhhqqhG/pAap4OL+7AFcmErs8Hmq2CKND8UH3WXXsgVTawXf91YD4lJT44Qnc8lK4XZaUeLC14UoOnKDTcH05qxoEajOv3dVrvp0mHUPzKdHQrMsCdFj7Bj5FvIm1hZJjuu7QLnqbdxlRU1xzpj8D2YIcA+PZ/WhS60GrNHeDFb9dfHh/OHz5d/DqxjVghik9C0ynauloA7b2rAQ5aZIWxG5nofDUkvtWG7cBQQ20PzTq4gqcQVgLuOp6gAgsEuL5zFY2CGs3RofABbJML54vcTKziut/5wr5/vFZhnO+5Dmxm/M2dSlZ1LdQs98hbgWFrmdMfrFzpSjgzAc/ITEm194cVztk8WSwxUJutyB8KfxzXDVbApBocMAxWZxu0ceZGjn2GqGdxcOOj7yamfugmuGsQlMUOwqIg/MBnEGoGdJwjhULwoQnWYILg/3ebZ33VQ/yRq8kDE8a0pm6Gr2pgfFeVmbKerCcKtQhKr6JY+OD6djwKoLzQ8FrtGzXvXcVD3Ia3at59MCFH1/mk7YNWAmrEXH+8Xygff1OuGITUIXIjvyUbmjTSzYXQhUaeCg7+QjkcFQP7t/Kwq1qlNf079ItoLKU5U28aV4aDMj/M19pyttkvdvBLopizT9OkOKYFy04z80wTdlMqsKpD7UL5NQiBLSFjCi5WwhTH1KmK3STOjE8dyxjtZ/PZYTVXTHu5xZ31eFbHFKe16LhUtky6qum2Jx/pDBZvtlk4JhXZBBVnrvvI12wJ2Wa4+PMNdTn5Jrg489XtSEK2GBVnrmgBQEKyKSzebCEK5+DKSDhHxpuzrUHpge6bXuj6MlKvAORtAc+yZOSNYXFmC6T0XmAQ75XMCMlINwPGmfEh8HUZ/VeGizPfo6f7MnZQGS7ufE0ZizeFNQBb1XOlbMIENs68nw5ytuIMF3e+L3LSfRmCranI6LEwKt5cNSnHDyks3mx1TX8CMvLNgHFm/B28BrrmSEi5gIwzZ7RQIh9fjIo/V/8gJ9sEF2++cLQpI10MawC2L3tNxlF/EdpArNEeNdORcmKaBpG3FUAAnEDGzqqAjDvneFu5lJwzZLw5SzqWsAYaS1hyjiWsYcYStmZae/dFQsIFZLw5e9rTXs4ltiI03qwDGQdSGBVnrp7uyDjlk8LizfZgv3ielGF2ERpv1r6MgRdGxZ+rGphHB/KTk3MRHWfuge5rof7kaTIOmklwvJkDeXtnAhtv3lKuMAaDrDAGr4F+OMpINwPGn7Gc231yYJwZyzpmHGrEGMk6ZIyGGjPKuk1gqF0Cz4YmYwtOYXFm+8NwZfTQKSw+bG18bl8eokVEw2zUl4UqDdjgO/UZXmj1aLuHqhlXUPacbidpTEdnOkFTPo+nha5tCvFjCcspBDwl9LYvZMoxeVNIj0NCx0r74NZdA6i6pQWBeTB1LTRdIau/JI8aED14mVIQq0XRp8SAEwmZKyWLKNXaBzm0AhATmJVaeKa3X0tBMsdoHKnenug90xIz8KngzzT3Y+ALCYfK6H3GkIeSASv0TUdIzEpiz/X2Qm+ZwQiNNlPbz/JaGAmZpC1bPtXbBj1L7FeOuoDvO64K/4yT0Rmg1ylmthCOavQKHoHGr+iOi4OKiKFScQ7Ma0wf+D2j56SPE3DYGRsbAp4Sevv6dvRHCF5s8RzK2jn4euEccr39fb148Klabt6y2/AXVuXumSR0yxzZ9ybpvEQ4XGyoKVSXBUqJZuaJEmpGsvDVE9Nz0Ink+vnQwcnnRiRUQMCHkul4kZCosIZQpp9ThXO/A8f8Q8gAo67OFSDwIaX5x8gupMgbgxWBYZCoq8afsgVUzVVdQKdYNGEamhT1c67q4zEqQuDrYcfjVEDAhdJ4VPiViumO2WxcfkRyLzYeHwJDb1rmuD1EwosCghOxUcKTIil+8YmZ1uYx2TBu0xA0aULck9Bn8MUrWChe21BIlS2ozArac8dBg8SlTpYFq0+akLwrp/iewsWjJ6DJVgNFwmIuIONMXC6yg1RnCWvyQJVYyvrbper2HzDymoCrONzRalI2DKdB4u0VpGLJLfCSiCEFjnQBGb5sSJqIDOOJDSfSyZF2SL1cGU3/JoglonQCsrDDWLhxi3NRyUIuBcONnQd803sCPuzdZeFIQvr5emCilQn02SWj4m6pjIZrm5eFXcd0JqfbvCzkuibDq2UnKGFYK3Id04S18WeyUCQhDcBU/Gp1S75dlrH7e/HY1bFsQ2vjyJPTGC+C7nOosXPCrOzVSWgiLQ3dLj8zo7zMYmcCStaFAKY0OEItGivnWHkLjRHNashQizFHuseogJR1iImmMcbfblW+XHeETgDpLnfqRTg/356Lyo3Fo7il2K7kyKiMSL62kV/6KMHcSw5GaPHlarPiI5FwmBgkb9cMge8IDngrJOsxcYh4C5JRB2GJnm86WaQEpJ9wuqJQOUeqQWnvQSKRzrsVr5gf370V0YhsDEW9aWsoY+nf5IsSR1gkbCLJc3XbJCWP4c4pdE+g+vl8HFE/x7Ir9nJlLJzrz8j0qmCkc+NxVfYjL+Thy7vVz/Llwo1XzrasDLodmIHqwMJRn00/jMR6kYph4zqhodNWVFzCbh+t3PNdBjq+lepQ/XSjZ1M266bdWU/ztq5LIo+RNrE+jU4+z+wGoQ80Fmc4UHCdIhFaiFhnVnYFDBzqKZaW3hUnAbECFI78fBBq/hGEahAaYndu1PKsQuLIN5KlNCP+ZWnYmuE/S8Euh/LzDX8yTyKyI04NmUY3BQwchjwSUDL5cqq4RQkKq8fFok0eSwZ2ES9upjTkKEh4ssNeUAp+ORbpAlkb2K7/Ks9cMYlHZH9Kak571Sqe/u6FlKkar/AnU4exF4KSJD6UjHcdRg4NtqQIp/Abm/8JXNzLP425Ryd9Chj3khbpmVsVMZ/QoWRCz3WFbldvVa4pqEHYytKCG7AN0IqPMjruHNbPNxiUxmHgaFyAv8DFJRnVAiz+PT7sZYCDAgoI0Al9V+hCEJV9O4jShfKe+wNiHS2S754fv007IcipwF6K9LSE8tjRpkkZa4DxufWhLFx8z9qeePeetdZP0BSonm/C4YfQ5HMnjNAMUtjKcbkNWwB4quW63kBNUPxOp2o55CSrFbL7tqdW/KUlPpz7McA+EpKut1uBZ/AGckBSeB7CACcQynQJT42H4jNGIOv+aGWDw+YKmv4DBFoll4pmjonD2ECq4qTAkS7oR2M1zWSJs4eauIcohCdyw3qzuY8iBg5j81QcHg/KwKwAhcdQvCxWYIsjGdKxcCpDz3d1EASqpoteXKEVYxXNTzg1l7W0EWpMOkdVxDBAa5eA2eBNYWSOVTQSdrAw4o4vHB6/j82xiPVhqdb8EpIiDg79UC5QdELJCjkamP5tj5SZ3tgtSSGWIHFnu49kI5sh4s5VqtZJIvr5ooyCnxnHJWQX7BVxcPV3oxIrA5Gu840MYGmv43e8CQ6RzTrRmDbpXH9/h5XIUjXffl7bqqn5k2BcWiUoP5+bwqUjsCVjM2L3lOsfrwF3u0XO8M3nloE1JbvRPjqO7xpiGGrwQ8j5ncRe01hnnnGnAODnazw5fAHth7BflgmqAEC6HhBlGtGfNMcBlgR1PQcjsrbnWos5bQpA+OTtMUCg+6YXur6qWZara/Bf49OsQ/UTtvRCoQls6wWzFrL3FIDwqT1YIE6AJg3BAh5OybxkKMIKkgE9wOglWYdKur4KpX8ev5MSlQUfFxpSl/pr9pz3svhmUWnEi0bDVZw9abgcYxdgW+a+29Cl1w32wFY13fZEVPGYYly5C0o7X5oOZQibCSaQd5jtrULX7Ug4cKyzD2wwAmzAAbaw1B8k8g5pPqrgRfVABPQOfU8FuKULybZN4MY6e8EGAXACIbc0k9BzvX3g24F4l4h19oHt+UKu+CVgY519YAevQQiEZEsikOdq+4AXtrpIYO+ygliB/mxo4qt5qrQN8H6JGjkEdALC78Q4KPAuKO0f0IlGnmntG9CJBo519oSNjhl5mpCtd2X0BdWdSaDpmzHsT+rtUwZaEAAxuXPIBpup7ddkhVzAVGqwrHcrVet9csBQeJ3P1PYB72v2IXLEO8qC3l59N/ADQbtFCfgFvf2qji9kQr5UcXzGWXc6cPUIHOCb4utOWXnfWQjR+EF/Py8uvR2JvEMquzrwY8UKFe29J1REM+gwL02dUBGNG+vkMaEiHHqut++EimjoWGdP2GO1VlJ131kh0eixzp6zQvpByMFaAnmulsOU1gjgsdr+4EeLcqrq+8/PiebQZf82fX5OeICPlXKbn+u2lJvf6tltPbfX9F9g4SMpQhxnTjW75SdX3mNKJ7kOVVi8TKfBIXDGkkRFnHQevUNPLMfCt82PwyLV3pcF7N5V4ET2iO2DgMCBz6hMeHAQFy/RaXAInHJJfigy8K4lRMLgxCuI9uLCw5PUCCR82I3NqReTwlXio7GhYuDHaLxWdQoKh7o3dnvi14oEj71OMWIdhPXK6tBnByYZbQrY01CwWnrDK6GfS7Q7Go/eO9eK8eZoLDpcq10bHY5Gou/+KjI6G41Grp97FDUmpwoSTlHUyJw4MRm7dBjKhMdUVtPPlSvhNd/4ofmgodvjekQb2vdgHiM/vi9GdaEcdM52/CNCujukj00tnR52oVshrT0Yy893ZAgBHy5ibGlEHERiLNIeIar9uf6HcqHtXWiRoLbcuLX3WM8Ix5pgKcaq+ecQTSyX16j4c9r8SJ19uqFEEr4ggn9I3YJFWbfUu57LqLn6ErqxsLOoqO1f6twzYbYgwJL5UtIULvaLslIPlhY8qcFTFBrujxESGVMSKldh4cE2t7sUKCoG9Ra4F6WozVLT1pKu+bVT4o2fJc28NJViSKdyolKkSVqZK4Vkdw9IErzpdmAyxG6XLnvcduPoVmQ0vVbzsn3u+W5cHzv35zFF1dR1DYbwfGfHY9FTZJQpZjnNAE+rejt35ygP3RYK8fhuVj4Jn9TJPWKrHLxJzGUAzwe6FgJD1SxTCwDfoRyFcZPuVsxpNQ6t68Cv+e66ohCoausMeYjjFLWIGc9QlACHf8SBMnjhG95S0JKaOts2cQRiTJvr6gIXHa/Q7cVicKxFRaeBcuwIaV+VvK3XPoeJ7/430MMpfmVaL9TS4x3kagfhpVfbKUkz2PdQVhRxQmkAjjZwQrS9vws7yusnlKEn2lbLQtk8NQlVU97JdF4HHRQJLasDo67Sqwwlw6iI8voJZT7QDBtMbINNSeG1E8Ivfrv+8viQCo+X41E/jfoBPwJUjSekoRsecDVlFwVeYu9l3Gnh0y8ZrvdT4vvC82bi7dDXtUYoqWjzSuxkTd0MX9XA+K4qM2U9WU+UusWhqzjZ3vTBhO+4zidtH0yvP94vlI+/KVfTLEIfGgW+njIe+XLTVTsjNTyfNOuxbpniFcaTSuIUuvr34i1kY6nmy7oalQwqfFoYzg6pRhtATddVsOErSjl3sriqmaQwHadZYN1osl2smclcoAIJQ8XjWLqgWIjTzU4iCeuRge87rgr/dNFV0QYIhFapNOnm8ArJXZ7iqtDT4cUdp/ISmoWGDKYTwgoVeeE4xKvqx2ePJlUFQnCDEA6vbLF2Ty4GHKfMS7r5FjjPRSpxJqlcHzyWarSam/Q2YyLIrykXh6Jwv6R4pUKdHnmP1yh6hfLNbzsq6bQ13XevwAFF53BAlE89XV3/+vU39frj57YvZLM0v87ms4+ruXLzeblt+/LDJ/Xy9uoa/vH57vbL9ZdH9eFvD4/Xn+NZrmfNiuJZwniHMIPIX28v7q/ULxefrwk5/+P/Rm74v369v1rOZsqvySdmqffXv1OEXszmbPL+AmX99eL+Gku9uv548fXTo3r/Uf314suVul23NmFJ0sPXu7vb+8cHVUmFPfSVxBFUKmo3X7UW9fE/btWP99f/hzD7YjeL/8OzViibzQXnWrFklldqDpefbi//t/r54svFb9f3hApi1olJQSb74vHi0+1v6t399QP83B3k1fXvN5fX6t31/c3dX67vLz4RQPE8QDFTRGdFny/Uy79cfPlyXVJRvOqpj3CaoQuj6+7Cf7u7uSWkJjd+dBX3l4u4ID/ffiGEovMU1BCGUXQFbXrYrJ/YT9DEFbHo9Fc/sbDLuH+8rAhOjsh0F33z5fH6/v7r3SO1VlSGT20VXX5+uHlQv8AWo/5+c//4FbWWrm+qf7m+uLq+Vz/efKI5tWSt3YHNT302/TBCVzL3dUifrz/f3v+NahJycNNdxd3tXyEnmgYiXO7hVG/vSXPp8a6xziHLp+vru8ebzyWwxevPCdGh61q3HpaKPtzEi3vZt5NIn6BP0KOZTizSjb8/9dhE96IypRC8nNuLhQjth5L2g/e8Og/KQ5hhVFuuFqra3iw5AL+8YNtGe7pJ6bTybCtTAPQIbRFxDUBoTxZqmbXHy7oNupNn8F8P8e1WhOp/yVb8o9A9AmeaPInWWiamfhjeJihrbrzGAo2D/g54WIYRg6GF2pj6Hc1xVV21zD0X7Sh7tb1vVJ89xls/Q73krJnR7q5thurBh45a9dy4hx6j8F0VvOjAG63yuaofhqbogufNmk33CIzTnTmfNe9jvJItvKR1NQg1x4i7umLXPy+P04fQ/fJSo/1Pf5pvhtf/Q/Md0zkGE82yRjB9ph68hL42JgAPGJoTmjoZf1H2hQ1aCDAKihdngzFgoCds8494awcZgpt/DOwEeKtmDXTiG7gt8AzIRmCAgxZZ5VUcOgBb+w7i8BDtyDY1fxJq/hGEZQQ1j1UGHufn8JsPl8nw43PL4Ud/DKpdDsJjIPHXH8KnyN6LAFIeB52fw28+/P7x7nmlthwO9UQAHMPUYoGvXtkeyW8fLDMMKzuvWoKpq5+1D2bdpFo3WILlZLf0EhzgQAtYcGBAIBClu9ZZnN8+/dEPBN4t3AoG9B+ep5oOdGHlkojQ9vA//Sn7UVCZ1Hix8/P4F1EwLM05Rtox2SDv+rbm6CX7dLQIvT+peax+aN9jRM8FkmprXql84DcfkhnFf/nX26+Pd18f1aub+3+b/su/3t3f/vv15SNabvm3CXyMOu9IB5usfU5MA0zwZEYZJ15ScD2yGYGDv1AOR8XYz+azw2qumHZlKbKFfY56XQhgmwHtSHQs9JMZhJngzEJ/td6en//woZnguBQAFZ0cLX5px/eSV77W6V/7IP2echypCcVRP8+nRAibTHOjMJjqyQ3Cn89WbGShb5gEpqXtg7g6BuZCiSnrRjhJpqGNfWRaRjwfOTk60SSLDPcaPlZSsElBXP7sJHlgYhkHSzvSzjqPbbN2KBz3HI0Hzv0fL+f4ZE6vitbB9p7HYn38dGr/f1q/1iNa1rP9czXzRhT/gelAadw9Y9qJ1M7bshvtBX7IxJ3/MMMnOLopDyh6FrDUcIfzxKzidNPXI0vzDeDBARVw9Ndu0z/yMHJgT25UpuzbT9708dQcaORef8yiyYYRrTp+YkwIOx/UxCZu+AR8CzYotsZGzSZ04vmDDYIAcji3gHMMnz6UN1EJ6KWZjFV8/icw1/t002b86c37P7/YFpKXZJOAEueTWUwZ1k/XMJ0j/Orr48dzOFL5cyIgHfVkew4ifWK7RgSddQDCyJvg6b0HEIbx9OtBMdTCYWg0dIs1QEEe8MPXBx3+DeVkw6npcNgi/S55hB1V0arlPDt48Esr6vKjk8CKV0bC+pw8pfPWE93X02Pxup9MpaBaC62buY1vtLPYlIrUkNCBrB1nb8/wQFm9v719PHt39vdvZ/fXny4eb36/Vos/fTt7B3FOvp39A77zcPP57tPN5c3j39SHx69XN7fq59urr5+uH6CA/4QSMPbr5MQ3dOvv/vO/3qIT8Lb7DAz4Mfbtb7MHH9zI15Pn0tSz1dyIedqAt8WHdJSepukn1XSCkPJ7YQuj6ga6aVlaGJ/wqpFXfD5EwWPdk3HmDvpvyWxT8MOtfyA7uKgauqHXPVc8uVT3THrEJb3V8xl6srpnyf1TLZ/ywRG23NqHaw941L1BbLGqeyjf2lR4AtWwxBPEdTX1FO8+f46/fANdjRO8w99+gLX/7CkMvXfT6Y8fP1J/D60zDYJp6kFAvDELPpm3xm+46aEvTSP+XPVAlwkomgNC73mGTQj6BflCvA8f+cHgjaeFIfATdZP/if5ELT1vvCmpX2LDYHCQNpL4j7d9W2A60Zckbzh/+HTxa5xZ4m3+0/3jtXoJO0XXQQM9XEB1E4SFn7JWjbuQLH8r+UzScm1YDQw11GAQ3+aRpxB2JpSnnuAjFiiDxD8ix4AmWgO6hvzn6tspfTg0DDXLPVYfKWzdPaWI/lhFGnhGyhI2flUK+XPl7cwTpOaoCKg8US8j9k24IZ8g1vB8g/wTD5Jeos4kZlL8rvs9xiaRg3gENjorA356FwH/P8HxlIl+k8bGWMVnEGpoN55khiYS9rS3euGlt1karrdZ0qe3dZma3lbSa72tZFh6W5sd622eEOgtkcboLTW3FeXbRDxzfhpqyud+gtLUy8xSTqbr7iet0AWKOFp7Iv8rHwR90hKfQNAqs2OX9/NkgF3eLmRpZHy9mN2P7dW6JKRdpVQzsbJJakoRyiaNzCd54l0O907wlk5eDdJaOlMasmm2zqxqut3kXTkpaixIPnr20KJNFZCbpuTSxME16XZT4+SjB80ViFEEH3cOrhhdcGwEg6Z4N4rb5OI5qfSspkiDjyIgqGLkl2sPruoAHaCYinH0dF9MdU/v9BaiCA5tBRXV00FUUaGJSiGKTEVMjTA1QZ7W1DX9CQhR9R28BrrWFMfy0YUG4IL0+AcxmtAdoqIUvew1MT1hqgzN1pqOoBDQAvEshCBd8SqCGF3C/K0lyt/ammnt3RcxujztaS9qcGAHYvy7pztiOnvvYL94niBniO4iFqRHDcyjo1li9MFRiBbqT54mpvcKgMj2FQgajOAbngWpEjXGF9eNROL6EXHDxmdDE1NOPwxXSN0rngAZUp+Nd4sMqCNJf6dm1AZQlSxyTYMQ1rfIK6jiP4eaqiqT6qTpVHLo6rfdDJdfCYEmltGm5q5tsiQpdG2zY6MjJe0bl9RaiUE2UnULMjQPcNwbNi+qtBSLPnGS1GadqaUsv2ObJeUAJ+oYEZNyArSPlYugUAsjLlU9CH3T6eisCUkm96qFV3lwY+zjOrL1oni/IDqzbvOQlxQnD0FJIXSSVL52gtj82M3+hEgMMRfZCyV5a0O6LQt/1Q/tSdG9OvDTGvJ1EzU+pKR1XkGp1WMOYqW0ZAuieZVtQTTVPH30pNc0IAXdFw2KwjDaFvtMaoRlN2WgULH7ajEppkcMQgjqsQRbktOxwyGkdF6mLUuJAwWNh4H6xC4lQV3DjYoYNT6F0DVyJMR1Xv8kpfQYplIE8Su97i6AENN5sYSU0mdWnZDUeW60LIWfpTtPOBJSfM1GySM5SOozx1UWBIep3ARxbLs9JrwIOd1nfkgxrXbhNUpCAU3/rgD12ml326PXxmKSXrK/HESqvxTAR0ris/sL6hsZYTHIx3KQgn1sf0nIx/aXgtxifynYB/UXlLiM/nJil9FJDHm7WeFjr6WCJqm9+rmScHTsDwruHPHSxfUJoegSu8c+dHnd91fQ5XWOGGrFxVNxXIX2iSJqJfKq5YTEAWo4FhxE+z4xUK3sQST2C68KkvGwv9A0+7q7gsTuXSZdXtw0Ocrr3GvRxeFWxFdi54jslMRCZecru7PE0vXd+FBst+pNl6Vq/jGyC2eI+UjFB4O5yjQdL+ro4mokhu534Jh/dByU1wl99bouNZYuT0+Lu3fVyWUVipun1LS4ecpMipurxI5ut0ZcVns4CTV5t8eiWE6NhxDZMcDM5RWyeeQtqPDl0PLbnEbtoMQcjkVW/Yrye9a/JvlJL6YMrqbFMVw+SgYjZFYNx7/wy0pSRv00FXLe5EvFZBocfgqyheNSnp2+ZYIFpvaK7RQUNCWGi/ccvXTec1SjLPlY1FaYh4gHEsOotbWCSrSqytmIZGWILcilItDld55laCW9+6RIK/GdTz+1kp5XJyFKeMSxJVVks0+qEs+qSsrvPCpuJb37IL6V+EJh91OSZzYqbkzhEpkUZRd2dXCJSk7L7jntUa/ELKWCQnln+ra3Ypa4bMqq8B136eZQ4tNJjaL0XgXQJJ1LoEZRQlqIUzlXLoSNi0NDO/oo17Dy14TSd5V/4K0Hl1HlB7XX1skmfSZ3YjjNWWY3/HkYqb1WdxqFR7xFm8OYIxeLfKzhPw8lnaNB0uqe2qNf7a6RmppjGOF9li8ahfsguXRKDUKjbzhUqyTqjZ/MmJol6CK+7Vdj2mjAmVoHUGRWNYXACXFa2BZ529iUpunFSPvxLCGqBtV4dTQb9qE+QK8lhwiG1+qhtOVi1Kh4u+nw2nBVFKEovaGPu6pyrR+gjlcaFo8CIlKnpq6C+LIfk2b5yYkN/lrM4Wig8kgPxlRzVPMulFPagL0cTJVJZaZ6vvmMctVytmecxFu1XNer1kDODE+owpVRoEIeg8oGjeWC5FKCyLtqZp5gFP6bwwJWnVTs+vgLx4ltVU3vfgywLD/tfDKT9CrcOqmpSbgLL5mEo3yTe4Gmif/zg6vpN5wlm0OIzo5nZpJ7GrteMt4n2nmnUmsdfbZDtVYyhLHMkpJ+pRwZwNJe02qZfOIiERsES+xlAppEFaUQXtsqum5VpgTu2fUKD/FHufK3t03ZLo0129zYJL8583sH8juWppXLk6Qx+umrqOQ3tzSGvIwHIljGnRuEv8ZXuv3Tqr2sKos9/+vs7ZnueiYwPpoWCPAdYtllZ/ixt9lFbXda+BSbruFCKPiG65tH09Gs7JX4W3xYEH4xfxtLQdOV6NNuu9soy81mHpdxEUFanGUIjB3xiRQ8bFDP53Nlvpmvl/PdUFgZ95wwmnq52Sm7zWynDA2/RfTNavrFZreb72brlXDsNSErG4HVarlarQer490GDmwUlNlsvZgvt7Pt6CyKQyzWcphtFVgW69E5dG8M85Wy280UZb0USKJu6M/qgmbL5WqzXoiHTplbYPRB2/VyMxuu5tQeQGd1levdcjZXFrPB3HzNgWfWjn+9XS0WijKYU6w9CM3o9zbz1Xwxnw3W89Tm52E06Hq1W69W25UYoPlpXlbvtVDWa2hOMTB7+CplBYMOZTMYzvane5k9wGK3Xm6Xi3Ggl88PM5p9sVOUzRpafwzwnSAvUMtbzFeDBUYtcyiwVpPZbLlYLDarwToKtiwNrKHEcrGebVezhQD0zeeGGW2vzJfz+XKnCKkzdeeoGTGvlhtlMd9tNhXIjXMF9FvBGfvh+ULZLGFTm7HrP3HDNWuj2Ww3C2W1WfayQrcav90p6/lcmXVQXX9vOWvFncEYeDnbrDuAaL4YnRHMZrvb7HbKshqTN2I5dfE687TQfLfarOar6rRQDYw2M+odcCwXygzWD6W1OVrc/s2IAQ5Ml7PFbFcN6rtAyG4XZ7XESoGRsLLcdbUEeRs3azNdLZBypXULabgenXmqbDtbr1dbSgDFqr9Tc1jDMT4cgm6q/XKj+tLl4eymn6/XyxV00B10q3V3y7M6yPV8s5htKfPZzRBO3V3P3AQ2s8VyvqSER11xdHSOMJ6fr3czZucIcYBnVBzpVfOdGuMMzTDAWKuLJyDVd5uq265nm81GqYZ5zeqz7rKXN1oulrMdill4IOhUFRfrHQwcV9suNSBDEG9n6lsXN7vFbrNebnqVRowERzD9GulmDSvHcrvr4qgb4HQaxqKZmfmsU10tb7fs02RQ5w0jGWYYlul8Bz66XHti6odOI4zlGnZdyrI6whhkLTK/xIPZuc92a2W7VgZbiDxxLQQb1vVqAzuA9XDT5vV3arDGDrvddrlbDF32bBfXsA7R56s1rBhDc6BdVME8R7nZzWAtXonCWridgzWeh15xATuNwZeeqSnfWIfEMOJYwjHx4Gv8J1KgMXfLCxgkrnbD70s4mbGOdZp6uVkqc8pIY1jMxaRezL3GYgs7V4UyMB24bpA595jXCZfQrS0p4eOwqMtZ2Vij3tl2ttwNt3rUIoUec+cxm8+3c8rAfVjIpaR6bKh3y8VivqaN74YFTaY/ZJ5EhcHGbLUW06VU0kqyzukt19v5fCO+Krvd+uvZdrGEccVSSHdyIs8m63LzfDabQ5chsPnR008yjhqXaH5lNxPYAKvpLZlX32bzNewJh9+QV5tAk3GmYLfZbuYDrnUyJXhi3Te4nSmb+YaybDU4+JPJnZj3reyUzWIzfGTNlgiLsSJt17PFAo50RZKozULGHMBu19DRzIffPdgyBxYb/u1C2a1hNzp4O2DLscU67tksttuVMvxgjTmJF2uYoMzW2+1yuIMHjNngWBsDrEtrZS1g1Nw23xxrt7BECyO7+eBhZUNuJ8bxxk7ZrXYCIvd26Z1Y12ZXcNShbCgLIKLQU/NHsc7UKnBgvVgN3xO3SVDFeP5gPVsvl7PV4IFcu9RjbOBhpD/bLuF/hYGnJ+tj7bFgoL9QNmvRsCtZ9VgnvnazxXo72w0eL7TLYsg6xoIW3ygLyuKmKPRRZ+zb+U5ZwaY6+JRjq5SGrNVmDiM0RVkNHte0zPbIvBqw3i5Xm9l6sIWhDjnuWFeMNlsF7cYb3Mv3TKLHvMFQ2W0Xa8rmPhG0TmdmYww+l6vZer2kbGUeo4BKGfMYF9jXqzXa6zVOc6nJyMdIYbuEIZ2AYT1r9kfGZr/ZwsH9YkHZQDMWjz5t5HyuzOe7zWyzFF0up7K1Mh+Vnc3ny+1m8J68X5ZW5l2Fm8VmsRxu+0+fHImssdZ2u5sps+GnYTpml2QOX2YzdAhzM3ij6ZtUktkbrHaz1XI33KFCDqkdmaf0tzDWXA+/stklEyfzdNpuNdsoy8Fjzu6pPplr3G4Fo83lYvClxV6pPVnHxRtlvV4shp+2bZ10mHX2bYX2ay3ng0c5jFmNWYfJsLWgzdeDx83t0yazbtderZYb2mZ2TgQMWM2T68ZU/UlzHGAVlyPxVx2b9m6+XS6Wi91gEcxp8AYIdN/0QtdXNctydQ3+q+s5GzSQVFYLkUwKC6ppMXSbGd1tdwtlwJwmrbDjvFbdho6b1XKxXQ+3/auWgdnb/OdrdOBgvZoN5oJOm5/aCDoVAhyP7LZbyvnXITK5aLrtddv7sFzM0R7HwcxNwLRAAJyg46ZGdIgWnSIVgvTZ0LplBFjP0XH81XB5qIhMLnG5dwu5ZtvlbLdZDuclCKBpyXdcNoFdo7Jai4EaF3234eASjjfQ2bXBGj09TYuVXxfKOtGwXCyWy9Vwy2n0jBudt2ott+vlbA6HCnGyzoebz3efbi5vHv+mPjx+vbq5Ve/ub++u7x9vrh/O3p1BRqVMorGCv6O0oIH2DIyH0NW//675JjpYH6Cv36E/0APoP2fx0UHL+oS6AYQGf/0u/Qc6Vvdu+hUGtcEUGslyI5S0IEmNCqmiG4RjAcFU8/Un2O3AL/Vz3TLPn9eT2URZoc9oC+R0jzLVJ7+lf080z5teJsyD6TX8xgvANFX9Nv2H9/14k2iJLUiHOG0FsiL7FcSJV0mJqMSrKDQ/vPWqFoov+z0cFWMPu5jDaq6Y9nJbedtw9UAmI0M8FYxJYtgH43st0JqWUZGE8UI+MnHOUaUg/pH8gZrjVZK1e/Tm87w+32sBQCyVyfJ8oSynD5nVH8LIMN3zNZ1fEAbqXkPXXjvGP5uWlAXwEza7Qe1R3yT/ATs/2NX9+/Xlo/pw+/X+Mu7v3v/5xbbe4K7zw7ez+WT27ewNcHTXMJ0j/OLr48fz7bezP//yzUmzfeMs37ZrAOvDiQzfCRec4PvsDXwb9uyQIiwf8CGLElBKbpSR++BaBvDfOJqNfkwy+ODf0K/QzOlv9DxYbyLf/FBTHleunpzMmD762rNmWtOPsJMPQRBOT+bWmtaqh14smzxzA920LDTqK6Q/4gCnUUc7eKEPwHDAStLrINUlDuuNpk5wHRBqtvXeKKhS6yDsXc030oVLnijqBNfXE5NvxTBbKI2nmtXgh8tTNU1oPYAk+zvK92Hohs4XR63sOjg1GeV6Q6mRWwejIadcbzgN8utg1aaX6w2oVnJLKMk9oAMiqiioBfairNSDpQVPavAUhYb7w0mtzBNdGy21ngaGAFxdDSkvUft+msQQtHgC57YpBBTEz3kCweyJEolKXsGOHNqkLMysWCRUwnPx2/WXx4fzh08Xv05sozecsrjTfRe+kSm7L7Cn8lq5pzuuUpLF/iCoYttjSLIsDgEjkXwKSSG1GR8ABYGn9BKJu/hoJkS2082NNSGyRncpuWJvxSV5VK33j9fqZZpXkQffqsB6101J58jB2jSxtSFbXT7H/jhqRbNh4WKTWtF1WCp5HftjqIhsp5tLWVRENgarXN0eTWprBFwMQJPaiKCa0ZEjkKrwdnhoeR15w6Lp6IhuAKPRdLSbHeHapmpFU7GUUz/21F8WR9UJH5zguUET3TLYU2dZXPPYoG42uGasQKxaEsMF6mOFJyrPXMXTBcQTlWceTIjNdT5p+6D0YOXR64/3C+Xjb8pV5cGq1PhOR8pz5coZwkoceWq2ctCjVjIuAyfGmRb4TzOC0wT/lApv2kgqvnBCWk4UdFVKpbFhbUHfOPEtn80lTV0b6uEYeVoGk5jWYmws8uzNbPuLjLQycCx8enVfA9Mhu70WbPaRnxzzlpJPho6NUXKxkKyMEnQMjHQ7kpYPxsbABk3TS0snBcfCB2pwDq68lHJ8LKyIfbbykqvAZOHoWZa8zDA4Bj5AYj8BmP1EnsNDTkIZPAZOh8DX5fUUGToGRkdP9+V15xk6JkamvEWUgmPko3quxE2JQMjA7Okgc2vK0DExepGZ0AsrH1OR1zdgbCxsNIkj1xQcCx9d05+AvIwyeAycvoPXQNccaUkV8DGwsnRDWkYYGxsb/yAznwQdCyN8uEdOQhgcI5+XvSbvuK8IsAMvtPHFdCSeyKMBZeGZn+STk16Oj4lVvONXYlYZPhZWUkexVoco1pI5irXYo1gbwtu7L9JSKuBjYeVpT3uZJ/+LAFl4BfIG6RgbAxtPd+QduKfgWPgc7BfPkzj8KwJk4eXLG0xgbGxs1MA8OpolNasiRgZ2ge5rof7kafIOqkiILNyA7L0VgZCFmcSrGwHz6kbwGuiHPlt7ByaUwWPjJPPSew6PgZPcI44u441I7gFH1GXEIfdSYZeVwjTBjZSEUnAMfH4YvQ4yDMsnBdfMxy7kfJOJShEX+3ZMucjQ4LXej0n9mvIl7atyRgSUe/j0XmHT0Sl7hMm95lro2qbAtkzeK59rL5uwctLQFOhBSZBYdRNCdL+8qltaEJgHM0kPMhbiGigNDEyJKNRiaSoF4EQC54xIs6e6mzBCTkBkQFBqc5n25hodJ2wfrRKn2lvg9Mx+R976Is30N2P1BXbPZZw+tQuuJEUJfdMRGA+RKHPtjTgts1eyn34wU+XN1tTCSOBEVdmaqfZpU9BRiR+A7zuuCv+M0wwZoPHEES3gKMeoZZnCDVNBkGTtpOGqFG3L8K16psxvEYklflnY4aP0Wgu/2CtQDhfVJO/wQ/Bij4W2jKGlRxsJba69nUcbC2aqvNFTNA9PcJb+0+MT3TI5eJQkV4M4N5JeQIDyYaYda6KfMgysAlXDV0+k16PDzVG0A40TkIwOu4CjHXDT8SKBMUIN7AxFyyrifgeO+YfAQLGulhSAtIOu+ccE0ujYCSStevJW3fapaibMcRcpp11iEQVjNRsbdxEImz8aG3kBRyvgYwNub+HkFvFxq7PbHm7e2sdGTSBpBG/K4DXTS0cb3WYN/BE72SL09r2smdav8TFTFxM7DzSJbLxNwXXb7q2Y4Ldnjr/OVitgyBsbDVirsi+/iK6UGKMuVFmdQtfGE9LexRc5jk/uND5GejJS6lQBpa17HaudxDWuvrK1GxC0nY6oOKaRyzcbFtGAsbY7Cbm07vSl40EBxS0YwOnHuUYDWGYMWnwTJxllV0+WMDVXaPwGvkNKIg4YUWsG8Yl7uSikkFpzyC/4kowJCWzIHoOowcL9UskI6V2WJUxMrUouDrVHTE+1Krko1KfWqOEgNLlBKwq1KQ2a/YJcREhgHfiMtQbUklX94lA7nxe7jOpmgdNuL9lR+SI0/2aNXRL8ZR9IAuxmGeiI2psFZQ8bYxxVsgaEMaWB6miBWAxD5ShUSzR6k6eWYCb0FlSByjuoR4M3Povn5UuKRnNLCEG5yyiCGnINr3JT04gNL7YDGYmWcfGrTfkdA5zGh7nAEQyYK88MSOJpMUlAXrsQAt8ZJQCpUKlH1iICKbxZvD15bE61wAYdbBWqxKjlmvo6Eg+3tl288o1P4y5KFF99itqzq8BLiJqbAnER3lhT1U1UWFZFTPLN8VwWhdQJbEO2cKJWjGsH3MbLiBhLVQoSVUjcXFVcMfzIC9v6q7p6QN7yV7pug2pq3Q7MQHUgafXZ9MNojJZToR9bXEM7dKnomO5/IJtGRZUsbOuwDRj1m3JaI3WdrczRooTFb9Zv4nYaIz+vgm9g4hP8pNJGMCPWnFmvgKRFfSCv2pUHfgEQAwsfhJp/BKEahMYYa1+1bKrAGFhFcpVMxF4ucBRj+M8SccgBDRlqZm1RfMeREk97zwKSFuGlNMBNNuQV9zE2fhog1pYvD4eoLQNTMgoUPCwcsLeQiEWOiFtARF4pzycsImWK9/+k/rQXqKJqbpLkO6rxCn+C4y4fIFVJAgop2dUhbVH9S4JwygU5WJ5Ax1yWaWwmCbVT8JhLTbzPalVc7brBkiE81x1hE1irMkqhdeIkV8tqQNihdR3ldY45uCGHAZI1SRzVcWiR2HxSEiqAY+/roM+FgOHrEIAT+u4I075Uju2AcgsJiQvBu0aEzZnp6HWNvI0c2EvxPoSAELuQNClGDbzm/IXlF8fy/e2pnfL9lJZEe1n1fBOGniOkLDhBsxkq00oK2RYsADzVcl2vQ1Ufa925aqucRrVanFqEbmAoObVuDdkA+0hgEqFuhZaB7NCUJWrDBMUTOPulXu0Y7ZF1aWRr4dCogqk51KNVHAnJ5MhaRHkSFg0FFL/EcjAm1sxqtNVtKg9KGumAP9aejeGKSFqMWdLHcewsD/4CoDZDlPJrwusvyYOOqGV5eL6rgyBQNX2cqVNakVQxDTopkNXi0coxHTcXkXRoT9Lg710NpWBSxcSxQ4BxU3zxBp8+IZc3RgtOdecpKotoWnjU/IVx0mxUKNAgNddk8p30rhipCqQEjJnTPpKTUoaLmZGErYbENWTfV2ipYza6LFl3EQ2T35AAfhkOt84iMoClvfLpKBJZ4qt7ojet6jmK5uaaPKtqvv28tlVT8yeBDOBLgIZspNhawms4po0bZ46ia8Vuzkdt+OZzJSSqnKzdR0deWXKgKDX4IXB/asJwGmvOT48WYAybvyRVJKwuEXyzU8MFGFzPyOpPmuMAi98ZWSxQfP3IdRfPYBbgtDtNaoBA900vdH1VsyxX1+C/ZCFTh23oQ6WpEYW3gYIZCmdKC3DalSl+Qfglcq1onLxCjnqIW57iqODp0cbGZ3MSGzevixIe8XG3YnOkYbMhpalPqsuIxtP/iE1ZVSSJK0Vdgip+MRywLXN/OoRrvGcH2Kqm25646hCDjitCQfXJa2Dgc4LnQgiMtfMdZZC6HY0EEWtuAghGAwhaAhR8II/EWHv4rgxTrP8kQNZ6zhJESxeYD4pAiDU3AgQBcAKBN22QIHPtTUDtYCzHgzU3AfR8gVc8EACx5iaAyQXBI2HMlTfBFDw7TaCsn4EugYyv8h4HY6q68TK0VgEbNQgRFq4lxOJrDnPV7YKQcTBmutsEIeNAxJpbAETbTj1N4CaAMs4CgJNw0UB1PJuS2pvsKvoOZbIJtbtCOa7IAtO8lpoQPYNruX4KvuOZrJvtrniGT/qafYicsdxRQXtjjwXxCN1nQgAtaG8ueJEXUZeKvcU91Pg59Qgc4JtjlXwZQpsx5zhIQTu/KTppAomxNkECHea4PWcFQ6uB8jhYa2ffKAPlcRBizW0HyiOBzLW3GSiPAxJrbgFw3PZDAmgzrh8HJ9bcYlyvHwQekCAw5spbTj+MBhMrbwdz5N69CqLdrMk4aOv3f9FmTUYKQLHqxlmT5uWePJv+6TWfxumWwMIbOQU6mBx8lgE2h9AwCE8uDxAcp9EBtwzY8NNi4x864laBEH7WEnpTER1viqENXthRqcCJ7NHrMQGkJXIJMLdFK7qnpwNu2eXnT/uh+ICvFjoJhoFBEO1FhzAnSRB42vOQA30j5sKVNSPjpiJhwz527T8FqGXNkaPes9X2UeL4U9jrA/pWJ+ia9hCRsZGw1ckC4/TGCAJF6whtZMSt9nQUo6OR8dZeSVMT54wMt80uBTLCGBlwjqJTlDA++goehihBCvQMmOWwONXObSYZql+UrkzSfOOH5gOiA+hwlEh3nYN5jPw4F6vqwufRqRQ+25l1d3gfk9oh3ehL55OWCkY05PZmpGLo2KIl6fT+ebf9Dakdqmb5I2m0vQuxFi/R7FCPYxk9t1NDO8Rihsoak/DMSyb+nFY7UnOTA0uexikUhwqEWuAtIxhgf1lZ1wAth04UN42K8nZlM1CmlBZQ6ZlRBjtoar8oK/VgacGTGjxFoeH+6JzAqZIMqioaDxFaZSmkvC6glWB/S1GeJe+ppVXza81BxiFSwwkoguEbxYkiSBPXMBdB7+x83LvN+Da1+l7z0j3dY944uhUZoKFxn3u+i4rptI9OLnYzdV2D4ccQcz6xgimiNMW4pxm0aVX7SReNMhJs4YPeEJubTgIlNbfqK0sbWhOqBvB8oGshMFTNMrUADBFOUpg0IZjWg09eQzOI8Msh1pwpcKs6GwEOt+GxFl/tLkcCXvhHHIKAlyGCCgo2Ul+j3ZLGJ9JsucZT4NCGR91eLAQhK6qbdnX05AfCc3l9znrit6dVuZYebxRT+8kvSTmtJ80ax0dfURpFbwCOSAbatdeTI0USRR/6pXuFw2/T5aop62Q8308NRVhD7eiuriSlRSn1aLJVSRR9PtAMG0xso7OeggSK/Ivfrr88PvSRX5BAkY+SL/aoyunrWDIxP5SquAIHLbJgqP/G0vbAIr6Jg+7LeEnQ3JsW9I9oGsY3lspmo72bTdB/L2arN+ir2UzZZ1/N4csejLTL79p6NEEuHRz8hTI5HBUj+Sf61342nx1Wc8W0l1v4OnTE5bdhNz8JTAgzmMBfJ0Go6fBPwne/S333RD1fKvPNfLfbrZXFZrlUVrvdNgtx34OX2J8bd1r49EtWCO+nxPf4Wds1gPUuTSABbffL+2n1u8SvEzaG372fQr8FyyqE/z77x/8DLMi16g===END_SIMPLICITY_STUDIO_METADATA
