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
# SIMPLICITY_STUDIO_METADATA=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=END_SIMPLICITY_STUDIO_METADATA
# END OF METADATA