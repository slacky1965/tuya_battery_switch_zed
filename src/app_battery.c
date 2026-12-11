#include "tl_common.h"
#include "zcl_include.h"

#include "app_main.h"


static bool battery_low_flag = false;

/* true when the last measurement was below LOW_VBAT_MV */
bool battery_low() {
    return battery_low_flag;
}

// 2200..3100 mv - 0..100%
static uint8_t get_battery_level(uint16_t battery_mv) {
    /* Zigbee 0% - 0x0, 50% - 0x64, 100% - 0xc8 */
    uint16_t battery_level = 0;
    if (battery_mv > MIN_VBAT_MV) {
        battery_level = (battery_mv - MIN_VBAT_MV) / ((MAX_VBAT_MV - MIN_VBAT_MV) / 0xC8);
        if (battery_level > 0xC8)
            battery_level = 0xC8;
    }
    return battery_level;
}

int32_t batteryCb(void *arg) {

    uint16_t voltage_raw = drv_get_adc_data();
    uint8_t level = get_battery_level(voltage_raw);
    battery_low_flag = voltage_raw < LOW_VBAT_MV;

    DEBUG(DEBUG_BATTERY_EN, "Voltage_raw: %d\r\n", voltage_raw);
    DEBUG(DEBUG_BATTERY_EN, "Voltage:     %d\r\n", voltage_raw/100);
    DEBUG(DEBUG_BATTERY_EN, "Level:       %d\r\n", level);

    zcl_setAttrVal(APP_ENDPOINT1, ZCL_CLUSTER_GEN_POWER_CFG, ZCL_ATTRID_BATTERY_PERCENTAGE_REMAINING, &level);

    if(zb_isDeviceJoinedNwk()) {
        TL_SCHEDULE_TASK(forceReportBattery, NULL);
    }

    return 0;
}

