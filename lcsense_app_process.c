#include <stdbool.h>
#include <stdint.h>

#include "em_core.h"
#include "sl_power_manager.h"

#include "lcsense_app.h"
#include "segment_lcd_app.h"

static volatile bool update_mode;
static volatile bool measurement_sleep_requested;
static volatile int32_t pending_steps;
static int32_t detection_count;

void app_request_mode_toggle(void)
{
  update_mode = true;
}

void app_request_step(int8_t direction)
{
  pending_steps += direction;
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
  int32_t steps;
  bool count_changed = false;
  CORE_DECLARE_IRQ_STATE;

  if (update_mode) {
    update_mode = false;
    detection_count = 0U;
    count_changed = true;
  }

  CORE_ENTER_ATOMIC();
  steps = pending_steps;
  pending_steps = 0;
  CORE_EXIT_ATOMIC();

  detection_count += steps;
  count_changed = count_changed || (steps != 0);

  if (count_changed && !segment_lcd_test_is_active()) {
    segment_lcd_show_count(detection_count);
  }
}

int32_t lcsense_detection_count_get(void)
{
  return detection_count;
}

sl_power_manager_on_isr_exit_t app_sleep_on_isr_exit(void)
{
  if (update_mode || (pending_steps != 0)) {
    return SL_POWER_MANAGER_WAKEUP;
  }
  return measurement_sleep_requested
         ? SL_POWER_MANAGER_SLEEP
         : SL_POWER_MANAGER_IGNORE;
}
