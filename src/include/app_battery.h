#ifndef SRC_INCLUDE_APP_BATTERY_H_
#define SRC_INCLUDE_APP_BATTERY_H_

#define MAX_VBAT_MV             3100                        /* 3100 mV - > battery = 100%         */
#define MIN_VBAT_MV             BATTERY_SAFETY_THRESHOLD    /* 2200 mV - > battery = 0%           */
#define LOW_VBAT_MV             2700                        /* below 2700 mV - battery low (status LED) */
#define BATTERY_TIMER_INTERVAL  TIMEOUT_4HOUR

int32_t batteryCb(void *arg);
bool battery_low();

#endif /* SRC_INCLUDE_APP_BATTERY_H_ */
