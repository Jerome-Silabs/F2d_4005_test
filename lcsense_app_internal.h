#ifndef LCSENSE_APP_INTERNAL_H
#define LCSENSE_APP_INTERNAL_H

#include <stdbool.h>
#include <stdint.h>
#include "app_lcsense_config.h"

typedef struct {
  uint8_t calibration_vref_source;
  uint8_t calibration_vref_min;
  uint8_t calibration_vref_max;
  uint8_t calibration_vref_step;
  uint8_t calibration_delay_min;
  uint8_t calibration_delay_max;
  uint8_t calibration_delay_step;
  uint8_t calibration_samples;
  uint8_t calibration_scan_rate_hz;
  uint8_t measure_vref_source;
  uint8_t measure_vref_div;
  uint8_t measure_delay_ticks;
  uint8_t measure_scan_rate_hz;
  uint8_t measure_evaluation;
  uint16_t measure_threshold[LCSENSE_CHANNEL_COUNT];
  uint16_t measure_window_size;
  uint16_t measure_window_init[LCSENSE_CHANNEL_COUNT];
} lcsense_cli_settings_t;

extern const lcsense_cli_settings_t default_settings;
extern lcsense_cli_settings_t settings;
extern volatile uint16_t debug_raw_count[LCSENSE_CHANNEL_COUNT];
extern volatile bool sequence_learning;
extern bool auto_calibration_active;
extern volatile bool sequence_capture_overflow;
extern volatile uint8_t sequence_channel_count;
extern volatile uint8_t sequence_capture_length;
extern volatile uint8_t sequence_capture_previous;
extern volatile bool sequence_capture_previous_valid;
extern volatile uint8_t sequence_capture_candidate_count;
extern uint8_t sequence_runtime_previous;
extern bool sequence_runtime_previous_valid;
extern uint8_t sequence_runtime_candidate_count;
extern volatile uint8_t sequence_capture[LCSENSE_SEQUENCE_CAPTURE_MAX];
extern uint8_t learned_sequence[LCSENSE_SEQUENCE_PATTERN_MAX];
extern uint8_t learned_sequence_length;
extern uint8_t learned_channel_count;

bool lcsense_calibration_run(uint8_t channel_count, bool auto_select);
void sequence_learning_start(uint8_t channel_count);
void measurement_settings_apply(void);
void measurement_sleep_start(void);
bool sequence_learned_pattern_find(void);
void sequence_channels_apply(uint8_t channel_count);

#endif
