#ifndef LCSENSE_APP_H
#define LCSENSE_APP_H

#include <stdbool.h>
#include <stdint.h>
#include "sl_power_manager.h"

void lcsense_app_init(void);
void lcsense_app_process_action(void);
int32_t lcsense_detection_count_get(void);
void app_request_mode_toggle(void);
void app_request_step(int8_t direction);
void app_set_measurement_sleep(bool enabled);
bool app_measurement_sleep_requested(void);
sl_power_manager_on_isr_exit_t app_sleep_on_isr_exit(void);

#endif
