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
 '-DSL_CODE_COMPONENT_GPIO=gpio' \
 '-DSL_CODE_COMPONENT_HAL_COMMON=hal_common' \
 '-DSL_CODE_COMPONENT_HAL_GPIO=hal_gpio' \
 '-DSL_CODE_COMPONENT_HAL_SYSRTC=hal_sysrtc' \
 '-DSL_CODE_COMPONENT_INTERRUPT_MANAGER=interrupt_manager' \
 '-DCMSIS_NVIC_VIRTUAL=1' \
 '-DCMSIS_NVIC_VIRTUAL_HEADER_FILE="cmsis_nvic_virtual.h"' \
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
 '-DSL_CODE_COMPONENT_GPIO=gpio' \
 '-DSL_CODE_COMPONENT_HAL_COMMON=hal_common' \
 '-DSL_CODE_COMPONENT_HAL_GPIO=hal_gpio' \
 '-DSL_CODE_COMPONENT_HAL_SYSRTC=hal_sysrtc' \
 '-DSL_CODE_COMPONENT_INTERRUPT_MANAGER=interrupt_manager' \
 '-DCMSIS_NVIC_VIRTUAL=1' \
 '-DCMSIS_NVIC_VIRTUAL_HEADER_FILE="cmsis_nvic_virtual.h"' \
 '-DSL_CODE_COMPONENT_CORE=core' \
 '-DSL_CODE_COMPONENT_SLEEPTIMER=sleeptimer'

INCLUDES += \
 -Iconfig \
 -Iautogen \
 -I. \
 -I$(COPIED_SDK_PATH)/platform_core/platform/Device/SiliconLabs/EFR32FG2D/Include \
 -I$(COPIED_SDK_PATH)/platform_core/platform/common/inc \
 -I$(COPIED_SDK_PATH)/boards/hardware/board/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/clock_manager/src \
 -I$(COPIED_SDK_PATH)/cmsis/Core/Include \
 -I$(COPIED_SDK_PATH)/cmsis/Core/Include/m-profile \
 -I$(COPIED_SDK_PATH)/cmsis/Core/Include/a-profile \
 -I$(COPIED_SDK_PATH)/platform_core/hardware/driver/configuration_over_swo/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/driver/debug/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/device_manager/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/device_init/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/emlib/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/driver/gpio/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/peripheral/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/interrupt_manager/inc \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/interrupt_manager/src \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/interrupt_manager/inc/arm \
 -I$(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/inc \
 -I$(COPIED_SDK_PATH)/boards/hardware/driver/mx25_flash_shutdown/inc/sl_mx25_flash_shutdown_eusart \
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

$(OUTPUT_DIR)/sdk/platform_core/platform/driver/gpio/src/sl_gpio.o: $(COPIED_SDK_PATH)/platform_core/platform/driver/gpio/src/sl_gpio.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/driver/gpio/src/sl_gpio.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/driver/gpio/src/sl_gpio.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/driver/gpio/src/sl_gpio.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/driver/gpio/src/sl_gpio.o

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

$(OUTPUT_DIR)/sdk/platform_core/platform/service/device_init/src/sl_device_init_emu_s2.o: $(COPIED_SDK_PATH)/platform_core/platform/service/device_init/src/sl_device_init_emu_s2.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/device_init/src/sl_device_init_emu_s2.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/device_init/src/sl_device_init_emu_s2.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_init/src/sl_device_init_emu_s2.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/device_init/src/sl_device_init_emu_s2.o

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

$(OUTPUT_DIR)/sdk/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.o: $(COPIED_SDK_PATH)/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/interrupt_manager/src/sl_interrupt_manager_cortexm.o

$(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.o: $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.c
	@$(POSIX_TOOL_PATH)echo 'Building $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ $(COPIED_SDK_PATH)/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.c
CDEPS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.d
OBJS += $(OUTPUT_DIR)/sdk/platform_core/platform/service/memory_manager/src/sl_memory_manager_region.o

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

$(OUTPUT_DIR)/project/autogen/sl_event_handler.o: autogen/sl_event_handler.c
	@$(POSIX_TOOL_PATH)echo 'Building autogen/sl_event_handler.c'
	@$(POSIX_TOOL_PATH)mkdir -p $(@D)
	$(ECHO)$(CC) $(CFLAGS) -c -o $@ autogen/sl_event_handler.c
CDEPS += $(OUTPUT_DIR)/project/autogen/sl_event_handler.d
OBJS += $(OUTPUT_DIR)/project/autogen/sl_event_handler.o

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