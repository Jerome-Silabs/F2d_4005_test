#include <stdbool.h>
#include <stdint.h>

#include "em_core.h"
#include "sl_power_manager.h"

#include "lcsense_app.h"

static volatile bool update_mode;
static volatile bool measurement_sleep_requested;
static volatile uint32_t pending_detections;
static uint32_t detection_count;

void app_request_mode_toggle(void)
{
  update_mode = true;
}

void app_request_detection(void)
{
  ++pending_detections;
}

void app_set_measurement_sleep(bool enabled)
{
  measurement_sleep_requested = enabled;
}

bool app_measurement_sleep_requested(void)
{
  return measurement_sleep_requested;
}

void lcsense_app_process_action(void)
{
  uint32_t detections;
  CORE_DECLARE_IRQ_STATE;

  if (update_mode) {
    update_mode = false;
    detection_count = 0U;
  }

  CORE_ENTER_ATOMIC();
  detections = pending_detections;
  pending_detections = 0U;
  CORE_EXIT_ATOMIC();

  detection_count += detections;
}

uint32_t lcsense_detection_count_get(void)
{
  return detection_count;
}

sl_power_manager_on_isr_exit_t app_sleep_on_isr_exit(void)
{
  if (update_mode || (pending_detections != 0U)) {
    return SL_POWER_MANAGER_WAKEUP;
  }
  return measurement_sleep_requested
         ? SL_POWER_MANAGER_SLEEP
         : SL_POWER_MANAGER_IGNORE;
}
