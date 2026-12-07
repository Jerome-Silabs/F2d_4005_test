#include <stdbool.h>
#include <stddef.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "em_lesense.h"
#include "sl_cli.h"
#include "sl_iostream.h"
#include "app_lcsense_config.h"
#include "lcsense_app.h"
#include "lcsense_app_internal.h"
#include "lcsense_cli.h"
#include "segment_lcd_app.h"

static const char *vref_source_name(uint8_t source)
{
  return (source == LCSENSE_VREF_SOURCE_1V25) ? "1v25" : "2v5";
}

static bool vref_source_parse(const char *text, uint8_t *source)
{
  if ((strcmp(text, "2v5") == 0) || (strcmp(text, "2.5") == 0)) {
    *source = LCSENSE_VREF_SOURCE_2V5;
    return true;
  }
  if ((strcmp(text, "1v25") == 0) || (strcmp(text, "1.25") == 0)) {
    *source = LCSENSE_VREF_SOURCE_1V25;
    return true;
  }
  return false;
}

static void cli_note_active(void)
{
  app_set_measurement_sleep(false);
}

static void cli_info(sl_cli_command_arg_t *args);
static void cli_get(sl_cli_command_arg_t *args);
static void cli_set(sl_cli_command_arg_t *args);
static void cli_start(sl_cli_command_arg_t *args);
static void cli_stop(sl_cli_command_arg_t *args);

static const sl_cli_command_info_t command_info_info =
  SL_CLI_COMMAND(cli_info, "Show device status and all LC settings", "", {
    SL_CLI_ARG_END,
  });
static const sl_cli_command_info_t command_info_get =
  SL_CLI_COMMAND(cli_get, "Read LC settings", "parameter\x1f"
                 "all | calibration.all | measure.all\x1f"
                 "calibration.vref_source | calibration.vref_range\x1f"
                 "calibration.delay_range | calibration.samples\x1f"
                 "calibration.rate | measure.vref_source | measure.vref\x1f"
                 "measure.delay | measure.rate | measure.evaluation\x1f"
                 "measure.thresholds | measure.window", {
    SL_CLI_ARG_STRING, SL_CLI_ARG_END,
  });
static const sl_cli_command_info_t command_info_set =
  SL_CLI_COMMAND(cli_set, "Change LC settings", "parameter\x1f"
                 "values...\x1f"
                 "Parameters:\x1f"
                 "defaults\x1f"
                 "calibration.vref_source 2v5|1v25\x1f"
                 "calibration.vref_range min max step\x1f"
                 "calibration.delay_range min max step\x1f"
                 "calibration.samples/rate value\x1f"
                 "measure.vref_source 2v5|1v25\x1f"
                 "measure.vref/delay/rate value\x1f"
                 "measure.evaluation threshold|sliding-window\x1f"
                 "measure.thresholds ch0 ch1 ch2\x1f"
                 "measure.window size init0 init1 init2\x1f"
                 "measure.from_calibration <CSV>\x1f"
                 "CSV: source,vref,delay_ticks,delay_ns,ch0,ch1,ch2\x1f"
                 "free_ch,free_count,damped_count,delta", {
    SL_CLI_ARG_STRING, SL_CLI_ARG_STRINGOPT, SL_CLI_ARG_END,
  });
static const sl_cli_command_info_t command_info_start =
  SL_CLI_COMMAND(cli_start, "Start a supported operation", "Usage: calibration [2|3 auto]|measure|sequence 2|3|lcd_test", {
    SL_CLI_ARG_STRING, SL_CLI_ARG_ADDITIONAL, SL_CLI_ARG_END,
  });
static const sl_cli_command_info_t command_info_stop =
  SL_CLI_COMMAND(cli_stop, "Stop calibration, sequence learning, or LCD test", "calibration|sequence|lcd_test", {
    SL_CLI_ARG_STRING, SL_CLI_ARG_END,
  });

static const sl_cli_command_entry_t root_commands[] = {
  { "info", &command_info_info, false },
  { "get", &command_info_get, false },
  { "set", &command_info_set, false },
  { "start", &command_info_start, false },
  { "stop", &command_info_stop, false },
  { NULL, NULL, false },
};
static sl_cli_command_group_t root_command_group = {
  { NULL },
  false,
  root_commands,
};

static void cli_print_calibration_settings(void)
{
  printf("char\r\n");
  printf("  .vref_source = %s\r\n", vref_source_name(settings.calibration_vref_source));
  printf("  .vref_range = %u %u %u\r\n", settings.calibration_vref_min,
         settings.calibration_vref_max, settings.calibration_vref_step);
  printf("  .delay_range = %u %u %u\r\n", settings.calibration_delay_min,
         settings.calibration_delay_max, settings.calibration_delay_step);
  printf("  .samples = %u\r\n", settings.calibration_samples);
  printf("  .rate = %u\r\n", settings.calibration_scan_rate_hz);
}

static void cli_print_measure_settings(void)
{
  printf("measure\r\n");
  printf("  .vref_source = %s\r\n", vref_source_name(settings.measure_vref_source));
  printf("  .vref = %u\r\n", settings.measure_vref_div);
  printf("  .delay = %u\r\n", settings.measure_delay_ticks);
  printf("  .rate = %u\r\n", settings.measure_scan_rate_hz);
  printf("  .thresholds\r\n");
  printf("    .0 = %u\r\n", settings.measure_threshold[0]);
  printf("    .1 = %u\r\n", settings.measure_threshold[1]);
  printf("    .2 = %u\r\n", settings.measure_threshold[2]);
  printf("  .evaluation = %s\r\n",
         (settings.measure_evaluation == LCSENSE_EVAL_COUNTER)
         ? "threshold" : "sliding-window");
  printf("  .mode = %s\r\n",
         app_measurement_sleep_requested()
         ? "measurement (RX wake armed)" : "CLI");
  printf("  .window\r\n");
  printf("    .size = %u\r\n", settings.measure_window_size);
  printf("    .init0 = %u\r\n", settings.measure_window_init[0]);
  printf("    .init1 = %u\r\n", settings.measure_window_init[1]);
  printf("    .init2 = %u\r\n", settings.measure_window_init[2]);
}

static bool cli_parse_u32(sl_cli_command_arg_t *args,
                          size_t argument,
                          uint32_t max_value,
                          uint32_t *value)
{
  const char *text = sl_cli_get_argument_string(args, argument);
  char *end = NULL;
  unsigned long parsed;
  int base = 10;

  if ((text == NULL) || (*text == '\0')) {
    return false;
  }
  if ((text[0] == '0') && ((text[1] == 'x') || (text[1] == 'X'))) {
    base = 16;
    text += 2;
  }
  parsed = strtoul(text, &end, base);
  if ((end == text) || (*end != '\0') || (parsed > max_value)) {
    return false;
  }
  *value = (uint32_t)parsed;
  return true;
}

static void cli_info(sl_cli_command_arg_t *args)
{
  (void)args;
  cli_note_active();
  printf("FG2D LC sense\r\n");
  printf("detections=%ld raw=%u,%u,%u\r\n",
         (long)lcsense_detection_count_get(),
         debug_raw_count[0], debug_raw_count[1], debug_raw_count[2]);
  cli_print_calibration_settings();
  cli_print_measure_settings();
}

static void cli_get(sl_cli_command_arg_t *args)
{
  const char *parameter = sl_cli_get_argument_string(args, 0U);
  cli_note_active();
  if ((strcmp(parameter, "all") == 0)
      || (strcmp(parameter, "calibration.all") == 0)) {
    cli_print_calibration_settings();
    if (strcmp(parameter, "all") == 0) {
      cli_print_measure_settings();
    }
  } else if (strcmp(parameter, "measure.all") == 0) {
    cli_print_measure_settings();
  } else if (strcmp(parameter, "calibration.vref_source") == 0) {
    printf("calibration.vref_source=%s\r\n", vref_source_name(settings.calibration_vref_source));
  } else if (strcmp(parameter, "calibration.vref_range") == 0) {
    printf("calibration.vref_range=%u %u %u\r\n", settings.calibration_vref_min,
           settings.calibration_vref_max, settings.calibration_vref_step);
  } else if (strcmp(parameter, "calibration.delay_range") == 0) {
    printf("calibration.delay_range=%u %u %u\r\n", settings.calibration_delay_min,
           settings.calibration_delay_max, settings.calibration_delay_step);
  } else if (strcmp(parameter, "calibration.samples") == 0) {
    printf("calibration.samples=%u\r\n", settings.calibration_samples);
  } else if (strcmp(parameter, "calibration.rate") == 0) {
    printf("calibration.rate=%u\r\n", settings.calibration_scan_rate_hz);
  } else if (strcmp(parameter, "measure.vref_source") == 0) {
    printf("measure.vref_source=%s\r\n", vref_source_name(settings.measure_vref_source));
  } else if (strcmp(parameter, "measure.vref") == 0) {
    printf("measure.vref=%u\r\n", settings.measure_vref_div);
  } else if (strcmp(parameter, "measure.delay") == 0) {
    printf("measure.delay=%u\r\n", settings.measure_delay_ticks);
  } else if (strcmp(parameter, "measure.rate") == 0) {
    printf("measure.rate=%u\r\n", settings.measure_scan_rate_hz);
  } else if (strcmp(parameter, "measure.evaluation") == 0) {
    printf("measure.evaluation=%s\r\n",
           (settings.measure_evaluation == LCSENSE_EVAL_COUNTER)
           ? "threshold" : "sliding-window");
  } else if (strcmp(parameter, "measure.thresholds") == 0) {
    printf("measure\r\n");
    printf("  .thresholds\r\n");
    printf("    .0=%u\r\n", settings.measure_threshold[0]);
    printf("    .1=%u\r\n", settings.measure_threshold[1]);
    printf("    .2=%u\r\n", settings.measure_threshold[2]);
  } else if (strcmp(parameter, "measure.window") == 0) {
    printf("measure\r\n");
    printf("  .window.size=%u\r\n", settings.measure_window_size);
    printf("  .window.init\r\n");
    printf("    .0=%u\r\n", settings.measure_window_init[0]);
    printf("    .1=%u\r\n", settings.measure_window_init[1]);
    printf("    .2=%u\r\n", settings.measure_window_init[2]);
  } else {
    printf("Unknown parameter: %s\r\n", parameter);
  }
}

static void cli_set(sl_cli_command_arg_t *args)
{
  const char *parameter = sl_cli_get_argument_string(args, 0U);
  int count = sl_cli_get_argument_count(args) - 1;
  uint32_t value[4] = { 0U, 0U, 0U, 0U };
  uint32_t max = 65535U;
  uint8_t source;

  cli_note_active();
  if (strcmp(parameter, "defaults") == 0) {
    if (count != 0) {
      printf("Usage: set defaults\r\n");
      return;
    }
    settings = default_settings;
    printf("OK: compiled defaults restored.\r\n");
    return;
  }
  if (strcmp(parameter, "calibration.vref_source") == 0) {
    if ((count != 1)
        || !vref_source_parse(sl_cli_get_argument_string(args, 1U), &source)) {
      printf("Usage: set calibration.vref_source 2v5|1v25\r\n");
      return;
    }
    settings.calibration_vref_source = source;
  } else if ((strcmp(parameter, "calibration.vref_range") == 0)
             || (strcmp(parameter, "calibration.delay_range") == 0)) {
    max = 255U;
    if ((count != 3)
        || !cli_parse_u32(args, 1U, max, &value[0])
        || !cli_parse_u32(args, 2U, max, &value[1])
        || !cli_parse_u32(args, 3U, max, &value[2])
        || (value[0] > value[1]) || (value[2] == 0U)
        || ((strcmp(parameter, "calibration.vref_range") == 0)
            && (value[1] > 63U))) {
      printf("Invalid range; use min max step (VREF 0..63; delay 0..255).\r\n");
      return;
    }
    if (strcmp(parameter, "calibration.vref_range") == 0) {
      settings.calibration_vref_min = (uint8_t)value[0];
      settings.calibration_vref_max = (uint8_t)value[1];
      settings.calibration_vref_step = (uint8_t)value[2];
    } else {
      settings.calibration_delay_min = (uint8_t)value[0];
      settings.calibration_delay_max = (uint8_t)value[1];
      settings.calibration_delay_step = (uint8_t)value[2];
    }
  } else if (strcmp(parameter, "measure.from_calibration") == 0) {
    static const uint32_t field_max[10] = {
      63U, 255U, 51200U, 65535U, 65535U,
      65535U, 2U, 65535U, 65535U, 65535U,
    };
    char *csv = (char *)sl_cli_get_argument_string(args, 1U);
    char *field;
    char *end;
    uint32_t parsed[10];

    if ((count != 1) || (csv == NULL)) {
      printf("Usage: set measure.from_calibration source,vref,delay_ticks,delay_ns,ch0,ch1,ch2,free_ch,free_count,damped_count,delta\r\n");
      return;
    }
    field = strtok(csv, ",");
    if ((field == NULL) || !vref_source_parse(field, &source)) {
      printf("Invalid calibration row: expected source 2v5 or 1v25.\r\n");
      return;
    }
    for (size_t i = 0U; i < 10U; ++i) {
      field = strtok(NULL, ",");
      if (field == NULL) {
        printf("Invalid calibration row: expected 11 comma-separated fields.\r\n");
        return;
      }
      unsigned long number = strtoul(field, &end, 10);
      if ((end == field) || (*end != '\0') || (number > field_max[i])) {
        printf("Invalid calibration row: field %u is out of range or not numeric.\r\n",
               (unsigned int)(i + 2U));
        return;
      }
      parsed[i] = (uint32_t)number;
    }
    if (strtok(NULL, ",") != NULL) {
      printf("Invalid calibration row: expected exactly 11 fields.\r\n");
      return;
    }

    settings.measure_vref_source = source;
    settings.measure_vref_div = (uint8_t)parsed[0];
    settings.measure_delay_ticks = (uint8_t)parsed[1];
    for (uint8_t channel = 0U; channel < LCSENSE_CHANNEL_COUNT; ++channel) {
      settings.measure_threshold[channel] = (uint16_t)parsed[7];
      settings.measure_window_init[channel] = (uint16_t)parsed[7];
    }
  } else if ((strcmp(parameter, "calibration.samples") == 0)
             || (strcmp(parameter, "calibration.rate") == 0)
             || (strcmp(parameter, "measure.vref") == 0)
             || (strcmp(parameter, "measure.delay") == 0)
             || (strcmp(parameter, "measure.rate") == 0)) {
    if ((count != 1) || !cli_parse_u32(args, 1U, 255U, &value[0])) {
      printf("Invalid value for %s.\r\n", parameter);
      return;
    }
    if (((strcmp(parameter, "calibration.samples") == 0)
         || (strcmp(parameter, "calibration.rate") == 0)
         || (strcmp(parameter, "measure.rate") == 0))
        && (value[0] == 0U)) {
      printf("Value must be greater than zero.\r\n");
      return;
    }
    if (strcmp(parameter, "measure.vref") == 0) {
      if (value[0] > 63U) {
        printf("measure.vref must be 0..63.\r\n");
        return;
      }
      settings.measure_vref_div = (uint8_t)value[0];
    } else if (strcmp(parameter, "measure.delay") == 0) {
      settings.measure_delay_ticks = (uint8_t)value[0];
    } else if (strcmp(parameter, "measure.rate") == 0) {
      settings.measure_scan_rate_hz = (uint8_t)value[0];
    } else if (strcmp(parameter, "calibration.samples") == 0) {
      settings.calibration_samples = (uint8_t)value[0];
    } else {
      settings.calibration_scan_rate_hz = (uint8_t)value[0];
    }
  } else if ((strcmp(parameter, "measure.vref_source") == 0)) {
    if ((count != 1)
        || !vref_source_parse(sl_cli_get_argument_string(args, 1U), &source)) {
      printf("Usage: set measure.vref_source 2v5|1v25\r\n");
      return;
    }
    settings.measure_vref_source = source;
  } else if (strcmp(parameter, "measure.evaluation") == 0) {
    const char *evaluation = sl_cli_get_argument_string(args, 1U);
    if ((count != 1) || (evaluation == NULL)) {
      printf("Usage: set measure.evaluation threshold|sliding-window\r\n");
      return;
    }
    if ((strcmp(evaluation, "threshold") == 0)
        || (strcmp(evaluation, "counter") == 0)) {
      settings.measure_evaluation = LCSENSE_EVAL_COUNTER;
    } else if (strcmp(evaluation, "sliding-window") == 0) {
      settings.measure_evaluation = LCSENSE_EVAL_SLIDING_WINDOW;
    } else {
      printf("Usage: set measure.evaluation threshold|sliding-window\r\n");
      return;
    }
    measurement_settings_apply();
  } else if (strcmp(parameter, "measure.thresholds") == 0) {
    if ((count != 3)
        || !cli_parse_u32(args, 1U, 65535U, &value[0])
        || !cli_parse_u32(args, 2U, 65535U, &value[1])
        || !cli_parse_u32(args, 3U, 65535U, &value[2])) {
      printf("Usage: set measure.thresholds ch0 ch1 ch2\r\n");
      return;
    }
    for (uint8_t channel = 0U; channel < LCSENSE_CHANNEL_COUNT; ++channel) {
      settings.measure_threshold[channel] = (uint16_t)value[channel];
    }
  } else if (strcmp(parameter, "measure.window") == 0) {
    if ((count != 4)
        || !cli_parse_u32(args, 1U, 65535U, &value[0])
        || !cli_parse_u32(args, 2U, 65535U, &value[1])
        || !cli_parse_u32(args, 3U, 65535U, &value[2])
        || !cli_parse_u32(args, 4U, 65535U, &value[3])
        || (value[0] == 0U)) {
      printf("Usage: set measure.window size init0 init1 init2\r\n");
      return;
    }
    settings.measure_window_size = (uint16_t)value[0];
    for (uint8_t channel = 0U; channel < LCSENSE_CHANNEL_COUNT; ++channel) {
      settings.measure_window_init[channel] = (uint16_t)value[channel + 1U];
    }
  } else {
    printf("Unknown parameter: %s\r\n", parameter);
    return;
  }
  printf("OK: %s updated.\r\n", parameter);
}

static void cli_start(sl_cli_command_arg_t *args)
{
  int argument_count = sl_cli_get_argument_count(args);
  const char *mode = sl_cli_get_argument_string(args, 0U);
  const char *option = (argument_count > 1)
                       ? sl_cli_get_argument_string(args, 1U) : NULL;
  const char *auto_option = (argument_count > 2)
                            ? sl_cli_get_argument_string(args, 2U) : NULL;
  cli_note_active();
  if ((mode == NULL) || (*mode == '\0')) {
    printf("Usage: start calibration [2|3 auto]|measure|sequence 2|3|lcd_test\r\n");
    return;
  }
  if (strcmp(mode, "calibration") == 0) {
    if ((option != NULL) || (auto_option != NULL)) {
      uint8_t channel_count;
      if (((strcmp(option != NULL ? option : "", "2") != 0)
           && (strcmp(option != NULL ? option : "", "3") != 0))
          || (auto_option == NULL)
          || (strcmp(auto_option, "auto") != 0)) {
        printf("Usage: start calibration 2|3 auto\r\n");
        return;
      }
      if (sequence_learning || auto_calibration_active) {
        printf("A calibration or sequence operation is already active.\r\n");
        return;
      }
      channel_count = (uint8_t)strtoul(option, NULL, 10);
      segment_lcd_test_stop();
      printf("Starting automatic %u-LC calibration. Keep the target stationary during the sweep.\r\n",
             channel_count);
      (void)fflush(stdout);
      segment_lcd_show_calibration();
      if (lcsense_calibration_run(channel_count, true)) {
        auto_calibration_active = true;
        printf("Static calibration applied. Rotate the target several full turns in one direction, then use 'stop calibration'.\r\n");
        sequence_learning_start(channel_count);
      } else {
        auto_calibration_active = false;
        printf("Automatic calibration found no usable separation; previous measurement settings restored.\r\n");
        segment_lcd_show_count(lcsense_detection_count_get());
      }
      return;
    }
    segment_lcd_test_stop();
    printf("Starting calibration; keep target conditions unchanged.\r\n");
    (void)fflush(stdout);
    segment_lcd_show_calibration();
    (void)lcsense_calibration_run(LCSENSE_CHANNEL_COUNT, false);
    printf("Calibration complete.\r\n");
    segment_lcd_show_count(lcsense_detection_count_get());
  } else if (strcmp(mode, "measure") == 0) {
    segment_lcd_test_stop();
    measurement_sleep_start();
  } else if (strcmp(mode, "lcd_test") == 0) {
    segment_lcd_test_start();
    printf("LCD test started. Use 'stop lcd_test' to stop it.\r\n");
  } else if (strcmp(mode, "sequence") == 0) {
    if ((option == NULL)
        || ((strcmp(option, "2") != 0) && (strcmp(option, "3") != 0))) {
      printf("Usage: start sequence 2|3\r\n");
      return;
    }
    auto_calibration_active = false;
    sequence_learning_start((uint8_t)strtoul(option, NULL, 10));
  } else {
    printf("Usage: start calibration [2|3 auto]|measure|sequence 2|3|lcd_test\r\n");
  }
}

void sequence_learning_start(uint8_t channel_count)
{
  if (sequence_learning) {
    printf("Sequence learning is already active. Use 'stop sequence'.\r\n");
    return;
  }
  sequence_channel_count = channel_count;
  sequence_capture_length = 0U;
  sequence_capture_previous_valid = false;
  sequence_capture_candidate_count = 0U;
  sequence_capture_overflow = false;
  sequence_runtime_previous_valid = false;
  sequence_runtime_candidate_count = 0U;
  learned_sequence_length = 0U;
  sequence_channels_apply(sequence_channel_count);
  sequence_learning = true;
  segment_lcd_show_count(lcsense_detection_count_get());
  printf("Sequence learning for %u LC started. Rotate the target several full turns in one direction, then use 'stop %s'.\r\n",
         channel_count,
         auto_calibration_active ? "calibration" : "sequence");
}

static void cli_stop(sl_cli_command_arg_t *args)
{
  const char *target = sl_cli_get_argument_string(args, 0U);
  bool automatic = auto_calibration_active;
  cli_note_active();
  if (strcmp(target, "lcd_test") == 0) {
    segment_lcd_test_stop();
    segment_lcd_show_count(lcsense_detection_count_get());
    printf("LCD test stopped; display reset to 0000.\r\n");
  } else if ((strcmp(target, "sequence") == 0)
             || (strcmp(target, "calibration") == 0)) {
    if ((strcmp(target, "calibration") == 0) && !automatic) {
      printf("No automatic calibration sequence is active.\r\n");
      return;
    }
    if (!sequence_learning) {
      printf("No sequence capture is active. The static calibration sweep cannot be interrupted.\r\n");
      return;
    }
    sequence_learning = false;
    LESENSE_ScanStop();
    while ((LESENSE_StatusGet() & LESENSE_STATUS_RUNNING) != 0U) {
    }
    if (sequence_capture_overflow) {
      learned_sequence_length = 0U;
      printf("%sSequence capture overflowed; repeat with fewer target turns.\r\n",
             automatic ? "Automatic calibration: " : "");
      measurement_settings_apply();
    } else if (!sequence_learned_pattern_find()) {
      printf("%sNo majority-supported SCANRES cycle found in %u transitions. Captured masks:",
             automatic ? "Automatic calibration: " : "",
             sequence_capture_length);
      for (uint8_t i = 0U; i < sequence_capture_length; ++i) {
        printf(" %u", sequence_capture[i]);
      }
      printf("\r\nRepeat several full turns in one direction.\r\n");
      measurement_settings_apply();
    } else {
      learned_channel_count = sequence_channel_count;
      sequence_channels_apply(sequence_channel_count);
      printf("%sLearned %u-LC SCANRES sequence:",
             automatic ? "Automatic calibration complete. " : "",
             sequence_channel_count);
      for (uint8_t i = 0U; i < learned_sequence_length; ++i) {
        printf(" %u", learned_sequence[i]);
      }
      if (sequence_channel_count == 2U) {
        printf("\r\n2-LC cycle counting enabled; direction is not available.\r\n");
      } else {
        printf("\r\nOnline counting enabled: forward turns increment, reverse turns decrement.\r\n");
      }
    }
    auto_calibration_active = false;
  } else {
    printf("Usage: stop calibration|sequence|lcd_test\r\n");
  }
}


void lcsense_cli_init(void)
{
  (void)sl_cli_command_add_command_group(sl_cli_default_handle,
                                         &root_command_group);
}
