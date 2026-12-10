# Add inputs and outputs from these tool invocations to the build variables
OUT_DIR += \
/$(SRC_PATH) \
/$(SRC_PATH)/zigbee/zcl \
/$(SRC_PATH)/zigbee/zdo \
/$(SRC_PATH)/zigbee/bdb \
/$(SRC_PATH)/common \
/$(SRC_PATH)/drv_sdk
 
OBJS += \
$(OUT_PATH)/$(SRC_PATH)/drv_sdk/drv_hw.o \
$(OUT_PATH)/$(SRC_PATH)/drv_sdk/drv_putchar.o \
$(OUT_PATH)/$(SRC_PATH)/common/main.o \
$(OUT_PATH)/$(SRC_PATH)/common/flash.o \
$(OUT_PATH)/$(SRC_PATH)/common/factory_reset.o \
$(OUT_PATH)/$(SRC_PATH)/zigbee/zcl/zcl_onoffSwitchCfg.o \
$(OUT_PATH)/$(SRC_PATH)/zigbee/zcl/zcl_reporting.o \
$(OUT_PATH)/$(SRC_PATH)/zigbee/bdb/bdb.o \
$(OUT_PATH)/$(SRC_PATH)/zigbee/zdo/zdp.o \
$(OUT_PATH)/$(SRC_PATH)/app_device.o \
$(OUT_PATH)/$(SRC_PATH)/app_button.o \
$(OUT_PATH)/$(SRC_PATH)/app_led.o \
$(OUT_PATH)/$(SRC_PATH)/app_on_off.o \
$(OUT_PATH)/$(SRC_PATH)/app_level.o \
$(OUT_PATH)/$(SRC_PATH)/app_color_temp.o \
$(OUT_PATH)/$(SRC_PATH)/app_scene.o \
$(OUT_PATH)/$(SRC_PATH)/app_pm.o \
$(OUT_PATH)/$(SRC_PATH)/app_battery.o \
$(OUT_PATH)/$(SRC_PATH)/app_reporting.o \
$(OUT_PATH)/$(SRC_PATH)/app_findbind.o \
$(OUT_PATH)/$(SRC_PATH)/app_repeat_cmd.o \
$(OUT_PATH)/$(SRC_PATH)/app_endpoint_cfg.o \
$(OUT_PATH)/$(SRC_PATH)/app_utility.o \
$(OUT_PATH)/$(SRC_PATH)/app_main.o \
$(OUT_PATH)/$(SRC_PATH)/zb_appCb.o \
$(OUT_PATH)/$(SRC_PATH)/zcl_appCb.o

# Each subdirectory must supply rules for building sources it contributes
$(OUT_PATH)/$(SRC_PATH)/%.o: $(SRC_PATH)/%.c 
	@echo 'Building file: $<'
	@$(CC) $(GCC_FLAGS) $(INCLUDE_PATHS) -c -o"$@" "$<"


