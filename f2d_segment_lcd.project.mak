####################################################################
# Automatically-generated file. Do not edit!                       #
# Makefile Version 21                                              #
####################################################################

BASE_SDK_PATH = /Users/jecloute/.silabs/slt/installs/conan/p/simplf21f16a407b39/p
BASE_PKG_PATH = /Users/jecloute/.silabs/slt/installs
UNAME:=$(shell $(POSIX_TOOL_PATH)uname -s | $(POSIX_TOOL_PATH)sed -e 's/^\(CYGWIN\).*/\1/' | $(POSIX_TOOL_PATH)sed -e 's/^\(MINGW\).*/\1/')
ifeq ($(UNAME),MINGW)
# Translate "C:/super" into "/C/super" for MinGW make.
SDK_PATH := /$(shell $(POSIX_TOOL_PATH)echo $(BASE_SDK_PATH) | sed s/://)
PKG_PATH := /$(shell $(POSIX_TOOL_PATH)echo $(BASE_PKG_PATH) | sed s/://)
endif
SDK_PATH ?= $(BASE_SDK_PATH)
PKG_PATH ?= $(BASE_PKG_PATH)
COPIED_SDK_PATH ?= simplicity_sdk_2026.6.2

# This uses the explicit build rules below
PROJECT_SOURCE_FILES =

C_SOURCE_FILES   += $(filter %.c, $(PROJECT_SOURCE_FILES))
CXX_SOURCE_FILES += $(filter %.cpp, $(PROJECT_SOURCE_FILES))
CXX_SOURCE_FILES += $(filter %.cc, $(PROJECT_SOURCE_FILES))
ASM_SOURCE_FILES += $(filter %.s, $(PROJECT_SOURCE_FILES))
ASM_SOURCE_FILES += $(filter %.S, $(PROJECT_SOURCE_FILES))
LIB_FILES        += $(filter %.a, $(PROJECT_SOURCE_FILES))

C_DEFS += \
 '-DDEBUG_EFM=1' \
 '-DEFR32FG2DB010F512IM48=1' \
 '-DSL_CODE_COMPONENT_SYSTEM=system' \
 '-DSL_BOARD_NAME="BRD4277A"' \
 '-DSL_BOARD_REV="A04"' \
 '-DHARDWARE_BOARD_DEFAULT_RF_BAND_868=1' \
 '-DHARDWARE_BOARD_SUPPORTS_2_RF_BANDS=1' \
 '-DHARDWARE_BOARD_SUPPORTS_RF_BAND_868=1' \
 '-DHARDWARE_BOARD_SUPPORTS_RF_BAND_915=1' \
 '-DHFXO_FREQ=39000000' \
 '-DSL_CODE_COMPONENT_CLOCK_MANAGER=clock_manager' \
 '-DSL_COMPONENT_CATALOG_PRESENT=1' \
 '-DSL_CODE_COMPONENT_DEVICE_PERIPHERAL=device_peripheral' \
 '-DSL_CODE_COMPONENT_DMA_CHANNEL=dma_channel' \
 '-DSL_CODE_COMPONENT_DMA_MANAGER=dma_manager' \
 '-DSL_CODE_COMPONENT_GPIO=gpio' \
 '-DSL_CODE_COMPONENT_HAL_COMMON=hal_common' \
 '-DSL_CODE_COMPONENT_HAL_GPIO=hal_gpio' \
 '-DSL_CODE_COMPONENT_HAL_LDMA=hal_ldma' \
 '-DSL_CODE_COMPONENT_HAL_SYSRTC=hal_sysrtc' \
 '-DSL_CODE_COMPONENT_INTERRUPT_MANAGER=interrupt_manager' \
 '-DCMSIS_NVIC_VIRTUAL=1' \
 '-DCMSIS_NVIC_VIRTUAL_HEADER_FILE="cmsis_nvic_virtual.h"' \
 '-DSL_CODE_COMPONENT_MEMORY_MANAGER=memory_manager' \
 '-DSL_CODE_COMPONENT_POWER_MANAGER=power_manager' \
 '-DSL_CODE_COMPONENT_CORE=core' \
 '-DSL_CODE_COMPONENT_SLEEPTIMER=sleeptimer'

ASM_DEFS += \
 '-DDEBUG_EFM=1' \
 '-DEFR32FG2DB010F512IM48=1' \
 '-DSL_CODE_COMPONENT_SYSTEM=system' \
 '-DSL_BOARD_NAME="BRD4277A"' \
 '-DSL_BOARD_REV="A04"' \
 '-DHARDWARE_BOARD_DEFAULT_RF_BAND_868=1' \
 '-DHARDWARE_BOARD_SUPPORTS_2_RF_BANDS=1' \
 '-DHARDWARE_BOARD_SUPPORTS_RF_BAND_868=1' \
 '-DHARDWARE_BOARD_SUPPORTS_RF_BAND_915=1' \
 '-DHFXO_FREQ=39000000' \
 '-DSL_CODE_COMPONENT_CLOCK_MANAGER=clock_manager' \
 '-DSL_COMPONENT_CATALOG_PRESENT=1' \
 '-DSL_CODE_COMPONENT_DEVICE_PERIPHERAL=device_peripheral' \
 '-DSL_CODE_COMPONENT_DMA_CHANNEL=dma_channel' \
 '-DSL_CODE_COMPONENT_DMA_MANAGER=dma_manager' \
 '-DSL_CODE_COMPONENT_GPIO=gpio' \
 '-DSL_CODE_COMPONENT_HAL_COMMON=hal_common' \
 '-DSL_CODE_COMPONENT_HAL_GPIO=hal_gpio' \
 '-DSL_CODE_COMPONENT_HAL_LDMA=hal_ldma' \
 '-DSL_CODE_COMPONENT_HAL_SYSRTC=hal_sysrtc' \
 '-DSL_CODE_COMPONENT_INTERRUPT_MANAGER=interrupt_manager' \
 '-DCMSIS_NVIC_VIRTUAL=1' \
 '-DCMSIS_NVIC_VIRTUAL_HEADER_FILE="cmsis_nvic_virtual.h"' \
 '-DSL_CODE_COMPONENT_MEMORY_MANAGER=memory_manager' \
 '-DSL_CODE_COMPONENT_POWER_MANAGER=power_manager' \
 '-DSL_CODE_COMPONENT_CORE=core' \
 '-DSL_CODE_COMPONENT_SLEEPTIMER=sleeptimer'

INCLUDES += \
 -Iconfig \
 -Iautogen \
 -I. \
 -I$(COPIED_SDK_PATH)/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Include \
 -I$(COPIED_SDK_PATH)/platform_core/platform/common/inc \
 -I$(COPIED_SDK_PATH)/boards/hardware/board/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/cli/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/cli/src \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/src \
 -I$(COPIED_SDK_PATH)/cmsis/Core/Include \
 -I$(COPIED_SDK_PATH)/cmsis/Core/Include/m-profile \
 -I$(COPIED_SDK_PATH)/cmsis/Core/Include/a-profile \
 -I$(COPIED_SDK_PATH)/platform_core/hardware/driver/configuration_over_swo/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/driver/debug/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/device_init/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/driver/dma_channel/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/dma_manager/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/dma_manager/src \
 -I$(COPIED_SDK_PATH)/platform_core/platform/emlib/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/common/errno_error_codes/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/driver/gpio/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/peripheral/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/hfxo_manager/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/hfxo_manager/src \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/interrupt_manager/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/interrupt_manager/src \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/interrupt_manager/inc/arm \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/iostream/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src \
 -I$(COPIED_SDK_PATH)/boards/hardware/driver/mx25_flash_shutdown/inc/sl_mx25_flash_shutdown_eusart \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/common \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/sleep_loop \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/sl_main/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/sl_main/src \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/sleeptimer/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/sleeptimer/src \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/udelay/inc

GROUP_START =-Wl,--start-group
GROUP_END =-Wl,--end-group

PROJECT_LIBS = \
 -lgcc \
 -lc \
 -lm \
 -lnosys

LIBS += $(GROUP_START) $(PROJECT_LIBS) $(GROUP_END)

LIB_FILES += $(filter %.a, $(PROJECT_LIBS))

C_FLAGS += \
 -mcpu=cortex-m33 \
 -mthumb \
 -mfpu=fpv5-sp-d16 \
 -mfloat-abi=hard \
 -std=c18 \
 -mcmse \
 -Wall \
 -Wextra \
 -Os \
 -fdata-sections \
 -ffunction-sections \
 -fomit-frame-pointer \
 -g \
 --specs=nano.specs \
 -fno-lto

CXX_FLAGS += \
 -mcpu=cortex-m33 \
 -mthumb \
 -mfpu=fpv5-sp-d16 \
 -mfloat-abi=hard \
 -std=c++17 \
 -fno-rtti \
 -fno-exceptions \
 -mcmse \
 -Wall \
 -Wextra \
 -Os \
 -fdata-sections \
 -ffunction-sections \
 -fomit-frame-pointer \
 -g \
 --specs=nano.specs \
 -fno-lto

ASM_FLAGS += \
 -mcpu=cortex-m33 \
 -mthumb \
 -mfpu=fpv5-sp-d16 \
 -mfloat-abi=hard \
 -x assembler-with-cpp

LD_FLAGS += \
 -mcpu=cortex-m33 \
 -mthumb \
 -mfpu=fpv5-sp-d16 \
 -mfloat-abi=hard \
 -T"autogen/linkerfile.ld" \
 --specs=nano.specs \
 -Wl,-Map=$(OUTPUT_DIR)/$(PROJECTNAME).map \
 -Wl,--wrap=_free_r -Wl,--wrap=_malloc_r -Wl,--wrap=_calloc_r -Wl,--wrap=_realloc_r \
 -fno-lto \
 -Wl,--gc-sections


####################################################################
# Pre/Post Build Rules                                             #
####################################################################
pre-build:
	# No pre-build defined

post-build: $(OUTPUT_DIR)/$(PROJECTNAME).out
	# No post-build defined

####################################################################
# SDK Build Rules                                                  #
####################################################################
$(OUTPUT_DIR)/sdk/boards/hardware/board/src/sl_board_control_gpio.o: $(COPIED_SDK_PATH)/boards/hardware/board/src/sl_board_control_gpio.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/boards/hardware/board/src/sl_board_control_gpio.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/boards/hardware/board/src/sl_board_control_gpio.c
CDEPS += $(OUTPUT_DIR)/sdk/boards/hardware/board/src/sl_board_control_gpio.d
OBJS += $(OUTPUT_DIR)/sdk/boards/hardware/board/src/sl_board_control_gpio.o

$(OUTPUT_DIR)/sdk/boards/hardware/board/src/sl_board_init.o: $(COPIED_SDK_PATH)/boards/hardware/board/src/sl_board_init.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/boards/hardware/board/src/sl_board_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/boards/hardware/board/src/sl_board_init.c
CDEPS += $(OUTPUT_DIR)/sdk/boards/hardware/board/src/sl_board_init.d
OBJS += $(OUTPUT_DIR)/sdk/boards/hardware/board/src/sl_board_init.o

$(OUTPUT_DIR)/sdk/boards/hardware/driver/mx25_flash_shutdown/src/sl_mx25_flash_shutdown_eusart/sl_mx25_flash_shutdown.o: $(COPIED_SDK_PATH)/boards/hardware/driver/mx25_flash_shutdown/src/sl_mx25_flash_shutdown_eusart/sl_mx25_flash_shutdown.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/boards/hardware/driver/mx25_flash_shutdown/src/sl_mx25_flash_shutdown_eusart/sl_mx25_flash_shutdown.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/boards/hardware/driver/mx25_flash_shutdown/src/sl_mx25_flash_shutdown_eusart/sl_mx25_flash_shutdown.c
CDEPS += $(OUTPUT_DIR)/sdk/boards/hardware/driver/mx25_flash_shutdown/src/sl_mx25_flash_shutdown_eusart/sl_mx25_flash_shutdown.d
OBJS += $(OUTPUT_DIR)/sdk/boards/hardware/driver/mx25_flash_shutdown/src/sl_mx25_flash_shutdown_eusart/sl_mx25_flash_shutdown.o

$(OUTPUT_DIR)/sdk/platform_core/hardware/driver/configuration_over_swo/src/sl_cos.o: $(COPIED_SDK_PATH)/platform_core/hardware/driver/configuration_over_swo/src/sl_cos.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/hardware/driver/configuration_over_swo/src/sl_cos.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/hardware/driver/configuration_over_swo/src/sl_cos.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/hardware/driver/configuration_over_swo/src/sl_cos.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/hardware/driver/configuration_over_swo/src/sl_cos.o

$(OUTPUT_DIR)/sdk/platform_core/platform/common/src/sl_assert.o: $(COPIED_SDK_PATH)/platform_core/platform/common/src/sl_assert.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/common/src/sl_assert.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/common/src/sl_assert.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/common/src/sl_assert.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/common/src/sl_assert.o

$(OUTPUT_DIR)/sdk/platform_core/platform/common/src/sl_core_cortexm.o: $(COPIED_SDK_PATH)/platform_core/platform/common/src/sl_core_cortexm.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/common/src/sl_core_cortexm.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/common/src/sl_core_cortexm.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/common/src/sl_core_cortexm.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/common/src/sl_core_cortexm.o

$(OUTPUT_DIR)/sdk/platform_core/platform/common/src/sl_slist.o: $(COPIED_SDK_PATH)/platform_core/platform/common/src/sl_slist.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/common/src/sl_slist.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/common/src/sl_slist.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/common/src/sl_slist.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/common/src/sl_slist.o

$(OUTPUT_DIR)/sdk/platform_core/platform/common/src/sl_string.o: $(COPIED_SDK_PATH)/platform_core/platform/common/src/sl_string.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/common/src/sl_string.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/common/src/sl_string.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/common/src/sl_string.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/common/src/sl_string.o

$(OUTPUT_DIR)/sdk/platform_core/platform/common/src/sl_syscalls.o: $(COPIED_SDK_PATH)/platform_core/platform/common/src/sl_syscalls.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/common/src/sl_syscalls.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/common/src/sl_syscalls.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/common/src/sl_syscalls.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/common/src/sl_syscalls.o

$(OUTPUT_DIR)/sdk/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/startup_efr32fg2d.o: $(COPIED_SDK_PATH)/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/startup_efr32fg2d.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/startup_efr32fg2d.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/startup_efr32fg2d.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/startup_efr32fg2d.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/startup_efr32fg2d.o

$(OUTPUT_DIR)/sdk/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/system_efr32fg2d.o: $(COPIED_SDK_PATH)/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/system_efr32fg2d.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/system_efr32fg2d.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/system_efr32fg2d.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/system_efr32fg2d.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Source/system_efr32fg2d.o

$(OUTPUT_DIR)/sdk/platform_core/platform/driver/debug/src/sl_debug_swo.o: $(COPIED_SDK_PATH)/platform_core/platform/driver/debug/src/sl_debug_swo.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/driver/debug/src/sl_debug_swo.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/driver/debug/src/sl_debug_swo.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/driver/debug/src/sl_debug_swo.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/driver/debug/src/sl_debug_swo.o

$(OUTPUT_DIR)/sdk/platform_core/platform/driver/dma_channel/src/sl_dma_channel.o: $(COPIED_SDK_PATH)/platform_core/platform/driver/dma_channel/src/sl_dma_channel.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/driver/dma_channel/src/sl_dma_channel.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/driver/dma_channel/src/sl_dma_channel.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/driver/dma_channel/src/sl_dma_channel.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/driver/dma_channel/src/sl_dma_channel.o

$(OUTPUT_DIR)/sdk/platform_core/platform/driver/dma_channel/src/sl_dma_descriptor_allocator.o: $(COPIED_SDK_PATH)/platform_core/platform/driver/dma_channel/src/sl_dma_descriptor_allocator.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/driver/dma_channel/src/sl_dma_descriptor_allocator.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/driver/dma_channel/src/sl_dma_descriptor_allocator.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/driver/dma_channel/src/sl_dma_descriptor_allocator.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/driver/dma_channel/src/sl_dma_descriptor_allocator.o

$(OUTPUT_DIR)/sdk/platform_core/platform/driver/gpio/src/sl_gpio.o: $(COPIED_SDK_PATH)/platform_core/platform/driver/gpio/src/sl_gpio.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/driver/gpio/src/sl_gpio.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/driver/gpio/src/sl_gpio.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/driver/gpio/src/sl_gpio.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/driver/gpio/src/sl_gpio.o

$(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_acmp.o: $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_acmp.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_acmp.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_acmp.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_acmp.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_acmp.o

$(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_burtc.o: $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_burtc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_burtc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_burtc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_burtc.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_burtc.o

$(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_cmu.o: $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_cmu.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_cmu.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_cmu.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_cmu.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_cmu.o

$(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_emu.o: $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_emu.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_emu.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_emu.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_emu.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_emu.o

$(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_eusart.o: $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_eusart.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_eusart.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_eusart.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_eusart.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_eusart.o

$(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_gpio.o: $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_gpio.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_gpio.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_gpio.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_gpio.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_gpio.o

$(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_lcd.o: $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_lcd.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_lcd.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_lcd.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_lcd.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_lcd.o

$(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_lesense.o: $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_lesense.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_lesense.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_lesense.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_lesense.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_lesense.o

$(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_msc.o: $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_msc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_msc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_msc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_msc.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_msc.o

$(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_prs.o: $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_prs.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_prs.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_prs.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_prs.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_prs.o

$(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_system.o: $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_system.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_system.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_system.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_system.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_system.o

$(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_timer.o: $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_timer.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_timer.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_timer.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_timer.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_timer.o

$(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_vdac.o: $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_vdac.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_vdac.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/emlib/src/em_vdac.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_vdac.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/emlib/src/em_vdac.o

$(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_eusart.o: $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_eusart.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_eusart.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_eusart.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_eusart.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_eusart.o

$(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_gpio.o: $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_gpio.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_gpio.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_gpio.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_gpio.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_gpio.o

$(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_ldma.o: $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_ldma.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_ldma.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_ldma.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_ldma.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_ldma.o

$(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_prs.o: $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_prs.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_prs.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_prs.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_prs.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_prs.o

$(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_syscfg.o: $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_syscfg.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_syscfg.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_syscfg.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_syscfg.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_syscfg.o

$(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_sysrtc.o: $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_sysrtc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_sysrtc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_sysrtc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_sysrtc.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_sysrtc.o

$(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_sysrtc_subsystem.o: $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_sysrtc_subsystem.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_sysrtc_subsystem.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_sysrtc_subsystem.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_sysrtc_subsystem.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_sysrtc_subsystem.o

$(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_system.o: $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_system.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_system.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/peripheral/src/sl_hal_system.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_system.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/peripheral/src/sl_hal_system.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli.o: $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli_arguments.o: $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli_arguments.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli_arguments.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli_arguments.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli_arguments.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli_arguments.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli_command.o: $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli_command.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli_command.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli_command.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli_command.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli_command.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli_input.o: $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli_input.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli_input.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli_input.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli_input.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli_input.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli_io.o: $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli_io.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli_io.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli_io.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli_io.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli_io.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli_tokenize.o: $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli_tokenize.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli_tokenize.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/cli/src/sl_cli_tokenize.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli_tokenize.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/cli/src/sl_cli_tokenize.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/clock_manager/src/sl_clock_manager.o: $(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/src/sl_clock_manager.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/src/sl_clock_manager.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/src/sl_clock_manager.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/clock_manager/src/sl_clock_manager.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/clock_manager/src/sl_clock_manager.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/clock_manager/src/sl_clock_manager_hal_s2.o: $(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/src/sl_clock_manager_hal_s2.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/src/sl_clock_manager_hal_s2.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/src/sl_clock_manager_hal_s2.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/clock_manager/src/sl_clock_manager_hal_s2.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/clock_manager/src/sl_clock_manager_hal_s2.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/clock_manager/src/sl_clock_manager_init.o: $(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/src/sl_clock_manager_init.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/src/sl_clock_manager_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/src/sl_clock_manager_init.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/clock_manager/src/sl_clock_manager_init.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/clock_manager/src/sl_clock_manager_init.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/clock_manager/src/sl_clock_manager_init_hal_s2.o: $(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/src/sl_clock_manager_init_hal_s2.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/src/sl_clock_manager_init_hal_s2.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/src/sl_clock_manager_init_hal_s2.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/clock_manager/src/sl_clock_manager_init_hal_s2.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/clock_manager/src/sl_clock_manager_init_hal_s2.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/device_init/src/sl_device_init_dcdc_s2.o: $(COPIED_SDK_PATH)/platform_core/platform/service/device_init/src/sl_device_init_dcdc_s2.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/device_init/src/sl_device_init_dcdc_s2.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/device_init/src/sl_device_init_dcdc_s2.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_init/src/sl_device_init_dcdc_s2.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_init/src/sl_device_init_dcdc_s2.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/clocks/sl_device_clock_efr32xg2d.o: $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/clocks/sl_device_clock_efr32xg2d.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/clocks/sl_device_clock_efr32xg2d.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/clocks/sl_device_clock_efr32xg2d.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/clocks/sl_device_clock_efr32xg2d.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/clocks/sl_device_clock_efr32xg2d.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/devices/sl_device_peripheral_hal_efr32xg2d.o: $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/devices/sl_device_peripheral_hal_efr32xg2d.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/devices/sl_device_peripheral_hal_efr32xg2d.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/devices/sl_device_peripheral_hal_efr32xg2d.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/devices/sl_device_peripheral_hal_efr32xg2d.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/devices/sl_device_peripheral_hal_efr32xg2d.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/dma/sl_device_dma_s2.o: $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/dma/sl_device_dma_s2.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/dma/sl_device_dma_s2.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/dma/sl_device_dma_s2.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/dma/sl_device_dma_s2.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/dma/sl_device_dma_s2.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/src/sl_device_clock.o: $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/src/sl_device_clock.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/src/sl_device_clock.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/src/sl_device_clock.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/src/sl_device_clock.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/src/sl_device_clock.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/src/sl_device_dma.o: $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/src/sl_device_dma.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/src/sl_device_dma.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/src/sl_device_dma.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/src/sl_device_dma.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/src/sl_device_dma.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/src/sl_device_gpio.o: $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/src/sl_device_gpio.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/src/sl_device_gpio.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/src/sl_device_gpio.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/src/sl_device_gpio.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/src/sl_device_gpio.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/src/sl_device_peripheral.o: $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/src/sl_device_peripheral.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/src/sl_device_peripheral.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/src/sl_device_peripheral.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/src/sl_device_peripheral.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_manager/src/sl_device_peripheral.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/dma_manager/src/sl_dma_manager.o: $(COPIED_SDK_PATH)/platform_core/platform/service/dma_manager/src/sl_dma_manager.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/dma_manager/src/sl_dma_manager.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/dma_manager/src/sl_dma_manager.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/dma_manager/src/sl_dma_manager.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/dma_manager/src/sl_dma_manager.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/dma_manager/src/sl_dma_manager_hal_ldma.o: $(COPIED_SDK_PATH)/platform_core/platform/service/dma_manager/src/sl_dma_manager_hal_ldma.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/dma_manager/src/sl_dma_manager_hal_ldma.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/dma_manager/src/sl_dma_manager_hal_ldma.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/dma_manager/src/sl_dma_manager_hal_ldma.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/dma_manager/src/sl_dma_manager_hal_ldma.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager.o: $(COPIED_SDK_PATH)/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager_hal_s2.o: $(COPIED_SDK_PATH)/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager_hal_s2.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager_hal_s2.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager_hal_s2.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager_hal_s2.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/hfxo_manager/src/sl_hfxo_manager_hal_s2.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.o: $(COPIED_SDK_PATH)/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/iostream/src/sl_iostream.o: $(COPIED_SDK_PATH)/platform_core/platform/service/iostream/src/sl_iostream.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/iostream/src/sl_iostream.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/iostream/src/sl_iostream.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/iostream/src/sl_iostream.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/iostream/src/sl_iostream.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/iostream/src/sl_iostream_dmadrv.o: $(COPIED_SDK_PATH)/platform_core/platform/service/iostream/src/sl_iostream_dmadrv.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/iostream/src/sl_iostream_dmadrv.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/iostream/src/sl_iostream_dmadrv.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/iostream/src/sl_iostream_dmadrv.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/iostream/src/sl_iostream_dmadrv.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/iostream/src/sl_iostream_eusart.o: $(COPIED_SDK_PATH)/platform_core/platform/service/iostream/src/sl_iostream_eusart.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/iostream/src/sl_iostream_eusart.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/iostream/src/sl_iostream_eusart.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/iostream/src/sl_iostream_eusart.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/iostream/src/sl_iostream_eusart.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/iostream/src/sl_iostream_retarget_stdio.o: $(COPIED_SDK_PATH)/platform_core/platform/service/iostream/src/sl_iostream_retarget_stdio.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/iostream/src/sl_iostream_retarget_stdio.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/iostream/src/sl_iostream_retarget_stdio.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/iostream/src/sl_iostream_retarget_stdio.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/iostream/src/sl_iostream_retarget_stdio.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/iostream/src/sl_iostream_uart.o: $(COPIED_SDK_PATH)/platform_core/platform/service/iostream/src/sl_iostream_uart.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/iostream/src/sl_iostream_uart.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/iostream/src/sl_iostream_uart.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/iostream/src/sl_iostream_uart.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/iostream/src/sl_iostream_uart.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager.o: $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_dynamic_reservation.o: $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_dynamic_reservation.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_dynamic_reservation.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_dynamic_reservation.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_dynamic_reservation.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_dynamic_reservation.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool.o: $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool_common.o: $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool_common.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool_common.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool_common.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool_common.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_pool_common.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.o: $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_retarget.o: $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_retarget.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_retarget.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_retarget.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_retarget.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_retarget.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sli_memory_manager_common.o: $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sli_memory_manager_common.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sli_memory_manager_common.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sli_memory_manager_common.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sli_memory_manager_common.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sli_memory_manager_common.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/power_manager/src/common/sl_power_manager_common.o: $(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/common/sl_power_manager_common.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/common/sl_power_manager_common.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/common/sl_power_manager_common.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/power_manager/src/common/sl_power_manager_common.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/power_manager/src/common/sl_power_manager_common.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/power_manager/src/common/sl_power_manager_em4.o: $(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/common/sl_power_manager_em4.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/common/sl_power_manager_em4.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/common/sl_power_manager_em4.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/power_manager/src/common/sl_power_manager_em4.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/power_manager/src/common/sl_power_manager_em4.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager.o: $(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_debug.o: $(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_debug.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_debug.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_debug.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_debug.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_debug.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_hal_s2.o: $(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_hal_s2.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_hal_s2.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_hal_s2.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_hal_s2.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/power_manager/src/sleep_loop/sl_power_manager_hal_s2.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/sl_main/src/sl_main_init.o: $(COPIED_SDK_PATH)/platform_core/platform/service/sl_main/src/sl_main_init.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/sl_main/src/sl_main_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/sl_main/src/sl_main_init.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/sl_main/src/sl_main_init.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/sl_main/src/sl_main_init.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/sl_main/src/sl_main_init_memory.o: $(COPIED_SDK_PATH)/platform_core/platform/service/sl_main/src/sl_main_init_memory.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/sl_main/src/sl_main_init_memory.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/sl_main/src/sl_main_init_memory.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/sl_main/src/sl_main_init_memory.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/sl_main/src/sl_main_init_memory.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/sl_main/src/sl_main_process_action.o: $(COPIED_SDK_PATH)/platform_core/platform/service/sl_main/src/sl_main_process_action.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/sl_main/src/sl_main_process_action.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/sl_main/src/sl_main_process_action.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/sl_main/src/sl_main_process_action.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/sl_main/src/sl_main_process_action.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/sleeptimer/src/sl_sleeptimer.o: $(COPIED_SDK_PATH)/platform_core/platform/service/sleeptimer/src/sl_sleeptimer.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/sleeptimer/src/sl_sleeptimer.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/sleeptimer/src/sl_sleeptimer.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/sleeptimer/src/sl_sleeptimer.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/sleeptimer/src/sl_sleeptimer.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_burtc.o: $(COPIED_SDK_PATH)/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_burtc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_burtc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_burtc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_burtc.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_burtc.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_sysrtc.o: $(COPIED_SDK_PATH)/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_sysrtc.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_sysrtc.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_sysrtc.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_sysrtc.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_sysrtc.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.o: $(COPIED_SDK_PATH)/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/sleeptimer/src/sl_sleeptimer_hal_timer.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/udelay/src/sl_udelay.o: $(COPIED_SDK_PATH)/platform_core/platform/service/udelay/src/sl_udelay.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/udelay/src/sl_udelay.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/udelay/src/sl_udelay.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/udelay/src/sl_udelay.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/udelay/src/sl_udelay.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/udelay/src/sl_udelay_armv6m_gcc.o: $(COPIED_SDK_PATH)/platform_core/platform/service/udelay/src/sl_udelay_armv6m_gcc.S
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/udelay/src/sl_udelay_armv6m_gcc.S'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(ASMFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/udelay/src/sl_udelay_armv6m_gcc.S
ASMDEPS_S += $(OUTPUT_DIR)/sdk/platform_core/platform/service/udelay/src/sl_udelay_armv6m_gcc.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/udelay/src/sl_udelay_armv6m_gcc.o

$(OUTPUT_DIR)/project/app.o: app.c
	@$(POSIX_TOOL_PATH)echo 'Building app.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ app.c
CDEPS += $(OUTPUT_DIR)/project/app.d
OBJS += $(OUTPUT_DIR)/project/app.o

$(OUTPUT_DIR)/project/autogen/sl_board_default_init.o: autogen/sl_board_default_init.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_board_default_init.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_board_default_init.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_board_default_init.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_board_default_init.o

$(OUTPUT_DIR)/project/autogen/sl_cli_command_table.o: autogen/sl_cli_command_table.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_cli_command_table.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_cli_command_table.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_cli_command_table.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_cli_command_table.o

$(OUTPUT_DIR)/project/autogen/sl_cli_instances.o: autogen/sl_cli_instances.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_cli_instances.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_cli_instances.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_cli_instances.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_cli_instances.o

$(OUTPUT_DIR)/project/autogen/sl_dma_manager_instances.o: autogen/sl_dma_manager_instances.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_dma_manager_instances.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_dma_manager_instances.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_dma_manager_instances.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_dma_manager_instances.o

$(OUTPUT_DIR)/project/autogen/sl_event_handler.o: autogen/sl_event_handler.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_event_handler.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_event_handler.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_event_handler.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_event_handler.o

$(OUTPUT_DIR)/project/autogen/sl_iostream_handles.o: autogen/sl_iostream_handles.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_iostream_handles.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_iostream_handles.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_iostream_handles.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_iostream_handles.o

$(OUTPUT_DIR)/project/autogen/sl_iostream_init_eusart_instances.o: autogen/sl_iostream_init_eusart_instances.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_iostream_init_eusart_instances.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_iostream_init_eusart_instances.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_iostream_init_eusart_instances.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_iostream_init_eusart_instances.o

$(OUTPUT_DIR)/project/autogen/sl_power_manager_handler.o: autogen/sl_power_manager_handler.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_power_manager_handler.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_power_manager_handler.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_power_manager_handler.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_power_manager_handler.o

$(OUTPUT_DIR)/project/autogen/sli_cli_hooks.o: autogen/sli_cli_hooks.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sli_cli_hooks.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sli_cli_hooks.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sli_cli_hooks.d
OBJS += $(OUTPUT_DIR)/project/autogen/sli_cli_hooks.o

$(OUTPUT_DIR)/project/lcsense_app.o: lcsense_app.c
	@$(POSIX_TOOL_PATH)echo 'Building lcsense_app.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ lcsense_app.c
CDEPS += $(OUTPUT_DIR)/project/lcsense_app.d
OBJS += $(OUTPUT_DIR)/project/lcsense_app.o

$(OUTPUT_DIR)/project/lcsense_cli.o: lcsense_cli.c
	@$(POSIX_TOOL_PATH)echo 'Building lcsense_cli.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ lcsense_cli.c
CDEPS += $(OUTPUT_DIR)/project/lcsense_cli.d
OBJS += $(OUTPUT_DIR)/project/lcsense_cli.o

$(OUTPUT_DIR)/project/lcsense_app_process.o: lcsense_app_process.c
	@$(POSIX_TOOL_PATH)echo 'Building lcsense_app_process.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ lcsense_app_process.c
CDEPS += $(OUTPUT_DIR)/project/lcsense_app_process.d
OBJS += $(OUTPUT_DIR)/project/lcsense_app_process.o

$(OUTPUT_DIR)/project/main.o: main.c
	@$(POSIX_TOOL_PATH)echo 'Building main.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ main.c
CDEPS += $(OUTPUT_DIR)/project/main.d
OBJS += $(OUTPUT_DIR)/project/main.o

$(OUTPUT_DIR)/project/segment_lcd_app.o: segment_lcd_app.c
	@$(POSIX_TOOL_PATH)echo 'Building segment_lcd_app.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ segment_lcd_app.c
CDEPS += $(OUTPUT_DIR)/project/segment_lcd_app.d
OBJS += $(OUTPUT_DIR)/project/segment_lcd_app.o

# Automatically-generated Simplicity Studio Metadata
# Please do not edit or delete these lines!
# SIMPLICITY_STUDIO_METADATA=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END_SIMPLICITY_STUDIO_METADATA
# END OF METADATA