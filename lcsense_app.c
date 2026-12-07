/***************************************************************************//**
 * @file app_init.c
 * @brief BRD4401A A02 on BRD4005A LC-sense application initialization.
 *
 * This is a board port of Silicon Labs' platform_segmentLCD_lcsense example.
 ******************************************************************************/

#include <stddef.h>
#include <stdbool.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "em_acmp.h"
#include "em_cmu.h"
#include "em_gpio.h"
#include "em_lesense.h"
#include "em_vdac.h"

#include "sl_gpio.h"
#include "sl_hal_gpio.h"

#include "lcsense_app.h"
#include "segment_lcd_app.h"
#include "app_lcsense_config.h"
#include "lcsense_app.h"
#include "sl_sleeptimer.h"
#include "sl_cli.h"
#include "sl_iostream.h"
#include "sl_iostream_uart.h"
#include "sl_iostream_init_eusart_instances.h"

#define LCSENSE_CALIBRATION_VREF_MIN_DEFAULT           38U
#define LCSENSE_CALIBRATION_VREF_MAX_DEFAULT           51U
#define LCSENSE_CALIBRATION_VREF_STEP_DEFAULT          2U
#define LCSENSE_CALIBRATION_DELAY_MIN_DEFAULT          0x60U
#define LCSENSE_CALIBRATION_DELAY_MAX_DEFAULT          0xA0U
#define LCSENSE_CALIBRATION_DELAY_STEP_DEFAULT         5U
#define LCSENSE_CALIBRATION_SAMPLES_DEFAULT            8U
#define LCSENSE_CALIBRATION_SCAN_RATE_DEFAULT          25U
#define LCSENSE_SEQUENCE_CAPTURE_MAX                  128U
#define LCSENSE_SEQUENCE_PATTERN_MAX                  16U
#define LCSENSE_SEQUENCE_STABLE_SCANS                 1U

#ifndef LCSENSE_EVAL_COUNTER
#define LCSENSE_EVAL_COUNTER 0U
#endif
#ifndef LCSENSE_EVAL_SLIDING_WINDOW
#define LCSENSE_EVAL_SLIDING_WINDOW 1U
#endif
#ifndef LCSENSE_EVALUATION_MODE
#define LCSENSE_EVALUATION_MODE LCSENSE_EVAL_SLIDING_WINDOW
#endif
#if (LCSENSE_EVALUATION_MODE != LCSENSE_EVAL_COUNTER) \
  && (LCSENSE_EVALUATION_MODE != LCSENSE_EVAL_SLIDING_WINDOW)
#error "Invalid default LCSENSE_EVALUATION_MODE"
#endif
#ifndef LCSENSE_THRESHOLD_DEFAULT
#define LCSENSE_THRESHOLD_DEFAULT 9U
#endif
#ifndef LCSENSE_THRESHOLD_CH0
#define LCSENSE_THRESHOLD_CH0 LCSENSE_THRESHOLD_DEFAULT
#endif
#ifndef LCSENSE_THRESHOLD_CH1
#define LCSENSE_THRESHOLD_CH1 LCSENSE_THRESHOLD_DEFAULT
#endif
#ifndef LCSENSE_THRESHOLD_CH2
#define LCSENSE_THRESHOLD_CH2 LCSENSE_THRESHOLD_DEFAULT
#endif
#ifndef LCSENSE_SLIDING_WINDOW_SIZE
#define LCSENSE_SLIDING_WINDOW_SIZE 1U
#endif
#ifndef LCSENSE_SLIDING_INIT_CH0
#define LCSENSE_SLIDING_INIT_CH0 9U
#endif
#ifndef LCSENSE_SLIDING_INIT_CH1
#define LCSENSE_SLIDING_INIT_CH1 9U
#endif
#ifndef LCSENSE_SLIDING_INIT_CH2
#define LCSENSE_SLIDING_INIT_CH2 9U
#endif

#define LCSENSE_VREF_SOURCE_2V5 0U
#define LCSENSE_VREF_SOURCE_1V25 1U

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

static const lcsense_cli_settings_t default_settings = {
  .calibration_vref_source = LCSENSE_VREF_SOURCE_2V5,
  .calibration_vref_min = LCSENSE_CALIBRATION_VREF_MIN_DEFAULT,
  .calibration_vref_max = LCSENSE_CALIBRATION_VREF_MAX_DEFAULT,
  .calibration_vref_step = LCSENSE_CALIBRATION_VREF_STEP_DEFAULT,
  .calibration_delay_min = LCSENSE_CALIBRATION_DELAY_MIN_DEFAULT,
  .calibration_delay_max = LCSENSE_CALIBRATION_DELAY_MAX_DEFAULT,
  .calibration_delay_step = LCSENSE_CALIBRATION_DELAY_STEP_DEFAULT,
  .calibration_samples = LCSENSE_CALIBRATION_SAMPLES_DEFAULT,
  .calibration_scan_rate_hz = LCSENSE_CALIBRATION_SCAN_RATE_DEFAULT,
  .measure_vref_source = LCSENSE_VREF_SOURCE_2V5,
  .measure_vref_div = LCSENSE_ACMP_VREF_DIV,
  .measure_delay_ticks = LCSENSE_NINTH_REBOUND_DELAY_TICKS,
  .measure_scan_rate_hz = LCSENSE_SCAN_RATE_HZ,
  .measure_evaluation = LCSENSE_EVALUATION_MODE,
  .measure_threshold = {
    LCSENSE_THRESHOLD_CH0,
    LCSENSE_THRESHOLD_CH1,
    LCSENSE_THRESHOLD_CH2,
  },
  .measure_window_size = LCSENSE_SLIDING_WINDOW_SIZE,
  .measure_window_init = {
    LCSENSE_SLIDING_INIT_CH0,
    LCSENSE_SLIDING_INIT_CH1,
    LCSENSE_SLIDING_INIT_CH2,
  },
};
static lcsense_cli_settings_t settings;
static volatile bool calibration_active;
static volatile bool calibration_collecting;
static volatile uint32_t calibration_sum[LCSENSE_CHANNEL_COUNT];
static volatile uint16_t calibration_samples;
static volatile uint8_t calibration_channel;


static volatile uint8_t debug_scanres;
static volatile uint8_t channel;
static volatile uint32_t debug_ch0_timing;

static volatile uint16_t lc_rebound_count[3];
static volatile uint16_t debug_raw_count[LCSENSE_CHANNEL_COUNT];
static uint8_t result_channel_index;
static volatile bool sequence_learning;
static bool auto_calibration_active;
static volatile bool sequence_capture_overflow;
static volatile uint8_t sequence_channel_count = LCSENSE_CHANNEL_COUNT;
static volatile uint8_t sequence_capture_length;
static volatile uint8_t sequence_capture_previous;
static volatile bool sequence_capture_previous_valid;
static volatile uint8_t sequence_capture_candidate;
static volatile uint8_t sequence_capture_candidate_count;
static volatile uint8_t sequence_capture[LCSENSE_SEQUENCE_CAPTURE_MAX];
static uint8_t learned_sequence[LCSENSE_SEQUENCE_PATTERN_MAX];
static uint8_t learned_sequence_length;
static uint8_t learned_channel_count = LCSENSE_CHANNEL_COUNT;
static int8_t learned_sequence_index = -1;
static uint8_t sequence_runtime_previous;
static bool sequence_runtime_previous_valid;
static uint8_t sequence_runtime_candidate;
static uint8_t sequence_runtime_candidate_count;

static void clock_init(void);
static void gpio_init(void);
static void vdac_init(void);
static void acmp_init(void);
static void lesense_init(void);
static void lesense_decoder_init(void);
static void mode_button_callback(uint8_t int_no, void *context);

static bool lcsense_calibration_run(uint8_t channel_count, bool auto_select);
static void lcsense_calibration_measure_point(uint8_t vref,
                                              uint8_t delay,
                                              uint8_t channel_count,
                                              uint16_t average[LCSENSE_CHANNEL_COUNT]);
static void sequence_learning_start(uint8_t channel_count);
static void acmp_vref_set(uint8_t vref_div, uint8_t vref_source);
static void measurement_settings_apply(void);
static void measurement_sleep_start(void);
static void cli_note_active(void);
static void cli_info(sl_cli_command_arg_t *args);
static void cli_get(sl_cli_command_arg_t *args);
static void cli_set(sl_cli_command_arg_t *args);
static void cli_start(sl_cli_command_arg_t *args);
static void cli_stop(sl_cli_command_arg_t *args);
static bool sequence_learned_pattern_find(void);
static bool sequence_scanres_is_usable(uint8_t scanres);
static void sequence_runtime_process(uint8_t scanres);
static void sequence_channels_apply(uint8_t channel_count);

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

static const sl_gpio_t mode_button_gpio = {
  .port = LCSENSE_MODE_BUTTON_PORT,
  .pin = LCSENSE_MODE_BUTTON_PIN,
};
static int32_t mode_button_interrupt = (int32_t)LCSENSE_MODE_BUTTON_INTERRUPT;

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

/***************************************************************************//**
 * During calibration, exactly one LESENSE channel is enabled. Therefore
 * every FIFO word belongs unambiguously to calibration_channel.
 ******************************************************************************/
void LESENSE_IRQHandler(void)
{
  uint32_t flags = LESENSE_IntGetEnabled();

  LESENSE_IntClear(flags);

  if ((flags & (LESENSE_IF_SCANDONE | LESENSE_IF_RESOF)) != 0U) {
    while ((LESENSE_StatusGet() & LESENSE_STATUS_RESFIFOV) != 0U) {
      uint16_t count = (uint16_t)LESENSE_ScanResultDataGet();
      debug_scanres = (uint8_t)LESENSE->SCANRES;

      if (calibration_collecting) {
        if (calibration_active) {
          debug_raw_count[calibration_channel] = count;
          calibration_sum[calibration_channel] += count;
          ++calibration_samples;
          if (calibration_samples >= settings.calibration_samples) {
            calibration_active = false;
          }
        }
      } else if (!sequence_learning) {
        uint8_t result_channel = result_channel_index;

        debug_raw_count[result_channel] = count;
        lc_rebound_count[result_channel] = count;

        result_channel_index =
          (uint8_t)((result_channel + 1U)
                    % sequence_channel_count);
      }
    }
  }

  /* SCANDONE samples the complete per-scan bitmask. RESOF is only a FIFO
   * overflow fallback for draining data; it is too sparse for sequence learn. */
  if ((flags & LESENSE_IF_SCANDONE) != 0U) {
    uint8_t scanres = (uint8_t)LESENSE_ScanResultGet();

    if (sequence_learning) {
      uint8_t mask = (uint8_t)((1U << sequence_channel_count) - 1U);
      scanres &= mask;
      if (!sequence_scanres_is_usable(scanres)) {
        sequence_capture_candidate_count = 0U;
      } else if (scanres == sequence_capture_candidate) {
        if (sequence_capture_candidate_count < LCSENSE_SEQUENCE_STABLE_SCANS) {
          ++sequence_capture_candidate_count;
        }
      } else {
        sequence_capture_candidate = scanres;
        sequence_capture_candidate_count = 1U;
      }
      if ((sequence_capture_candidate_count >= LCSENSE_SEQUENCE_STABLE_SCANS)
          && (!sequence_capture_previous_valid
              || (scanres != sequence_capture_previous))) {
        if (sequence_capture_length < LCSENSE_SEQUENCE_CAPTURE_MAX) {
          sequence_capture[sequence_capture_length++] = scanres;
          sequence_capture_previous = scanres;
          sequence_capture_previous_valid = true;
        } else {
          sequence_capture_overflow = true;
          sequence_learning = false;
        }
      }
    } else if (learned_sequence_length != 0U) {
      sequence_runtime_process(scanres);
    }
  }
  if (((flags & LESENSE_IF_DEC) != 0U)
      && !sequence_learning
      && (learned_sequence_length == 0U)) {
    app_request_step(1);
  }
}

/* BTN1 on BRD4005A is PC07 and is active low. */
static void mode_button_callback(uint8_t int_no, void *context)
{
  (void)context;

  if (int_no == (uint8_t)LCSENSE_MODE_BUTTON_INTERRUPT) {
    app_request_mode_toggle();
  }
}

static void clock_init(void)
{
  CMU_ClockEnable(cmuClock_GPIO, true);
  CMU_ClockEnable(cmuClock_ACMP0, true);
  CMU_ClockEnable(cmuClock_LCD, true);

  CMU_ClockSelectSet(cmuClock_EM23GRPACLK, cmuSelect_LFRCO);
  CMU_ClockEnable(cmuClock_LESENSE, true);
  CMU_ClockSelectSet(cmuClock_LESENSEHFCLK, cmuSelect_HFRCOEM23);
  CMU_HFRCOEM23BandSet(cmuHFRCOEM23Freq_20M0Hz);
  CMU_ClockEnable(cmuClock_HFRCOEM23, true);
  HFRCOEM23->CTRL_SET = HFRCO_CTRL_EM23ONDEMAND;

  CMU_ClockSelectSet(cmuClock_VDAC0, cmuSelect_HFRCOEM23);
  CMU_ClockEnable(cmuClock_VDAC0, true);
}

static void gpio_init(void)
{
  /*
   * Keep PA03 free of the trace mux before configuring its LESENSE route,
   * including when a debugger configuration enables SWO elsewhere.
   */
  sl_hal_gpio_enable_debug_swo(false);

  GPIO_PinModeSet(LCSENSE_SENSOR_PORT,
                  LCSENSE_SENSOR0_PIN,
                  gpioModePushPullAlternate,
                  0U);
  GPIO_PinModeSet(LCSENSE_SENSOR_PORT,
                  LCSENSE_SENSOR1_PIN,
                  gpioModePushPullAlternate,
                  0U);
  GPIO_PinModeSet(LCSENSE_SENSOR_PORT,
                  LCSENSE_SENSOR2_PIN,
                  gpioModePushPullAlternate,
                  0U);

  /* Disable the digital input buffer for alternate-function LESENSE pins. */
  GPIO->P_SET[LCSENSE_SENSOR_PORT].CTRL = GPIO_P_CTRL_DINDISALT;

  GPIO->LESENSEROUTE_CLR.ROUTEEN = GPIO_LESENSE_ROUTEEN_CH0OUTPEN
                                   | GPIO_LESENSE_ROUTEEN_CH1OUTPEN
                                   | GPIO_LESENSE_ROUTEEN_CH2OUTPEN;
  GPIO->LESENSEROUTE.CH0OUTROUTE =
    ((uint32_t)LCSENSE_SENSOR_PORT
     << _GPIO_LESENSE_CH0OUTROUTE_PORT_SHIFT)
    | ((uint32_t)LCSENSE_SENSOR0_PIN
       << _GPIO_LESENSE_CH0OUTROUTE_PIN_SHIFT);
  GPIO->LESENSEROUTE.CH1OUTROUTE =
    ((uint32_t)LCSENSE_SENSOR_PORT
     << _GPIO_LESENSE_CH1OUTROUTE_PORT_SHIFT)
    | ((uint32_t)LCSENSE_SENSOR1_PIN
       << _GPIO_LESENSE_CH1OUTROUTE_PIN_SHIFT);
  GPIO->LESENSEROUTE.CH2OUTROUTE =
    ((uint32_t)LCSENSE_SENSOR_PORT
     << _GPIO_LESENSE_CH2OUTROUTE_PORT_SHIFT)
    | ((uint32_t)LCSENSE_SENSOR2_PIN
       << _GPIO_LESENSE_CH2OUTROUTE_PIN_SHIFT);
  GPIO->LESENSEROUTE_SET.ROUTEEN = GPIO_LESENSE_ROUTEEN_CH0OUTPEN
                                   | GPIO_LESENSE_ROUTEEN_CH1OUTPEN
                                   | GPIO_LESENSE_ROUTEEN_CH2OUTPEN;

  GPIO_PinModeSet(LCSENSE_EXCITE_PORT,
                  LCSENSE_EXCITE_PIN,
                  gpioModeDisabled,
                  0U);

  GPIO_PinModeSet(LCSENSE_MODE_BUTTON_PORT,
                  LCSENSE_MODE_BUTTON_PIN,
                  gpioModeInputPullFilter,
                  1U);
  (void)sl_gpio_configure_external_interrupt(
    &mode_button_gpio,
    &mode_button_interrupt,
    SL_GPIO_INTERRUPT_FALLING_EDGE,
    mode_button_callback,
    NULL);
  NVIC_ClearPendingIRQ(GPIO_ODD_IRQn);
  NVIC_EnableIRQ(GPIO_ODD_IRQn);
}

static void acmp_vref_set(uint8_t vref_div, uint8_t vref_source)
{
  uint32_t negsel = (vref_source == LCSENSE_VREF_SOURCE_1V25)
                    ? ACMP_INPUTCTRL_NEGSEL_VREFDIV1V25
                    : ACMP_INPUTCTRL_NEGSEL_VREFDIV2V5;
  uint32_t inputctrl = ACMP0->INPUTCTRL;

  inputctrl &= ~(_ACMP_INPUTCTRL_NEGSEL_MASK | _ACMP_INPUTCTRL_VREFDIV_MASK);
  inputctrl |= negsel
               | (((uint32_t)vref_div << _ACMP_INPUTCTRL_VREFDIV_SHIFT)
                  & _ACMP_INPUTCTRL_VREFDIV_MASK);
  ACMP0->INPUTCTRL = inputctrl;
}

static void vdac_init(void)
{
  VDAC_Init_TypeDef init = VDAC_INIT_DEFAULT;
  VDAC_InitChannel_TypeDef channel = VDAC_INITCHANNEL_DEFAULT;

  init.reference = vdacRef2V5;
  init.onDemandClk = false;
  init.prescaler = VDAC_PrescaleCalc(VDAC0, 1000000U);

  channel.trigMode = vdacTrigModeLesense;
  channel.powerMode = vdacPowerModeLowPower;
  channel.sampleOffMode = true;
  channel.warmupKeepOn = false;
  channel.port = vdacChPortB;
  channel.pin = LCSENSE_EXCITE_PIN;
  channel.mainOutEnable = true;
  channel.auxOutEnable = false;
  channel.holdOutTime = 10U;

  GPIO->BBUSALLOC_SET = GPIO_BBUSALLOC_BEVEN0_VDAC0CH0;
  VDAC_Init(VDAC0, &init);
  VDAC_InitChannel(VDAC0, &channel, 0U);
  VDAC_Channel0OutputSet(VDAC0, LCSENSE_VDAC_CODE);
  VDAC_Enable(VDAC0, 0U, true);
}

static void acmp_init(void)
{
  ACMP_Init_TypeDef init = ACMP_INIT_DEFAULT;

  ACMP_Reset(ACMP0);
  init.vrefDiv = settings.measure_vref_div;
  init.accuracy = acmpAccuracyHigh;
  init.biasProg = 0x7U;
  init.hysteresisLevel = acmpHysteresis30Sym;
  ACMP_Init(ACMP0, &init);

  /* PA03/PA04/PA05 are AODD0/AEVEN0/AODD1 on this device. */
  GPIO->ABUSALLOC_SET = GPIO_ABUSALLOC_AODD0_ACMP0
                        | GPIO_ABUSALLOC_AEVEN0_ACMP0
                        | GPIO_ABUSALLOC_AODD1_ACMP0;
  ACMP0->INPUTCTRL_CLR = _ACMP_INPUTCTRL_NEGSEL_MASK
                          | _ACMP_INPUTCTRL_POSSEL_MASK;
  ACMP0->INPUTCTRL_SET = ACMP_INPUTCTRL_POSSEL_EXTPA;
  ACMP_Enable(ACMP0);
  while ((ACMP0->STATUS & ACMP_STATUS_ACMPRDY) == 0U) {
  }
  acmp_vref_set(settings.measure_vref_div,
                settings.measure_vref_source);
}

static void lesense_counter_decoder_init(void)
{
  LESENSE_DecStAll_TypeDef states = LESENSE_DECODER_CONF_DEFAULT;

  /* State 0: wait for SCANRES == 4. */
  states.St[0].curState = 0U;
  states.St[0].nextState = 1U;
  states.St[0].compMask = 0x8U;
  states.St[0].compVal = 0x4U;

  states.St[1].curState = 0U;
  states.St[1].nextState = 0U;
  states.St[1].compMask = 0xFU;
  states.St[1].compVal = 0U;

  /* State 1: wait indefinitely for SCANRES == 6. */
  states.St[2].curState = 1U;
  states.St[2].nextState = 2U;
  states.St[2].compMask = 0x8U;
  states.St[2].compVal = 0x6U;

  states.St[3].curState = 1U;
  states.St[3].nextState = 1U;
  states.St[3].compMask = 0xFU;
  states.St[3].compVal = 0U;

  /* State 2: wait indefinitely for SCANRES == 2, then count. */
  states.St[4].curState = 2U;
  states.St[4].nextState = 3U;
  states.St[4].compMask = 0x8U;
  states.St[4].compVal = 0x2U;
  states.St[4].setInt = true;

  states.St[5].curState = 2U;
  states.St[5].nextState = 2U;
  states.St[5].compMask = 0xFU;
  states.St[5].compVal = 0U;

  /*
   * State 3: lockout after a count.
   * Re-arm only once the next 4 state is observed.
   */
  states.St[6].curState = 3U;
  states.St[6].nextState = 0U;
  states.St[6].compMask = 0x8U;
  states.St[6].compVal = 0x4U;

  states.St[7].curState = 3U;
  states.St[7].nextState = 3U;
  states.St[7].compMask = 0xFU;
  states.St[7].compVal = 0U;

  LESENSE_DecoderStateAllConfig(&states);
}

static void lesense_sliding_window_decoder_init(void)
{
  LESENSE_DecStAll_TypeDef states = LESENSE_DECODER_CONF_DEFAULT;

  /* State 0: wait for SCANRES == 7. */
  states.St[0].curState = 0U;
  states.St[0].nextState = 1U;
  states.St[0].compMask = 0x8U;
  states.St[0].compVal = 0x7U;

  states.St[1].curState = 0U;
  states.St[1].nextState = 0U;
  states.St[1].compMask = 0xFU;
  states.St[1].compVal = 0U;

  /* State 1: wait for SCANRES == 5. */
  states.St[2].curState = 1U;
  states.St[2].nextState = 2U;
  states.St[2].compMask = 0x8U;
  states.St[2].compVal = 0x5U;

  states.St[3].curState = 1U;
  states.St[3].nextState = 1U;
  states.St[3].compMask = 0xFU;
  states.St[3].compVal = 0U;

  /* State 2: SCANRES == 6: one detected turn. */
  states.St[4].curState = 2U;
  states.St[4].nextState = 3U;
  states.St[4].compMask = 0x8U;
  states.St[4].compVal = 0x6U;
  states.St[4].setInt = true;

  states.St[5].curState = 2U;
  states.St[5].nextState = 2U;
  states.St[5].compMask = 0xFU;
  states.St[5].compVal = 0U;

  /* State 3: lockout; re-arm only on the next 7. */
  states.St[6].curState = 3U;
  states.St[6].nextState = 0U;
  states.St[6].compMask = 0x8U;
  states.St[6].compVal = 0x7U;

  states.St[7].curState = 3U;
  states.St[7].nextState = 3U;
  states.St[7].compMask = 0xFU;
  states.St[7].compVal = 0U;

  LESENSE_DecoderStateAllConfig(&states);
}

static void lesense_decoder_init(void)
{
  if (settings.measure_evaluation == LCSENSE_EVAL_COUNTER) {
    lesense_counter_decoder_init();
  } else {
    lesense_sliding_window_decoder_init();
  }
}

/* A sequence is accepted only when its prefix repeats consistently at least
 * twice. The capture starts at an arbitrary point in the target rotation. */
static bool sequence_learned_pattern_find(void)
{
  uint8_t length = sequence_capture_length;
  uint8_t best_period = 0U;
  uint8_t best_repetitions = 0U;
  uint8_t best_start = 0U;
  uint8_t minimum_period = (sequence_channel_count == 2U) ? 2U : 3U;
  uint8_t minimum_unique_masks = (sequence_channel_count == 2U) ? 2U : 3U;

  /* Find a short cycle that repeats several times anywhere in the capture.
   * Other valid SCANRES changes may occur before or after this clean segment. */
  for (uint8_t period = minimum_period;
       period <= LCSENSE_SEQUENCE_PATTERN_MAX;
       ++period) {
    if ((uint16_t)period * 3U > length) {
      continue;
    }
    for (uint8_t start = 0U;
         (uint16_t)start + ((uint16_t)period * 3U) <= length;
         ++start) {
      uint8_t unique_count = 0U;

      for (uint8_t i = 0U; i < period; ++i) {
        bool seen = false;
        for (uint8_t prior = 0U; prior < i; ++prior) {
          if (sequence_capture[start + i]
              == sequence_capture[start + prior]) {
            seen = true;
            break;
          }
        }
        if (!seen) {
          ++unique_count;
        }
      }
      if (unique_count < minimum_unique_masks) {
        continue;
      }

      uint8_t repetitions = 1U;
      bool repeat_matches = true;
      while (repeat_matches
             && ((uint16_t)start
                 + ((uint16_t)(repetitions + 1U) * period) <= length)) {
        for (uint8_t i = 0U; i < period; ++i) {
          if (sequence_capture[start + i]
              != sequence_capture[start + (repetitions * period) + i]) {
            repeat_matches = false;
            break;
          }
        }
        if (repeat_matches) {
          ++repetitions;
        }
      }
      if ((repetitions > best_repetitions)
          || ((repetitions == best_repetitions)
              && (repetitions >= 3U)
              && ((best_period == 0U) || (period < best_period)))) {
        best_period = period;
        best_repetitions = repetitions;
        best_start = start;
      }
    }
  }

  if ((best_period != 0U) && (best_repetitions >= 3U)) {
    learned_sequence_length = best_period;
    for (uint8_t i = 0U; i < best_period; ++i) {
      learned_sequence[i] = sequence_capture[best_start + i];
    }
    learned_sequence_index = -1;
    sequence_runtime_previous_valid = false;
    sequence_runtime_candidate_count = 0U;
    return true;
  }

  learned_sequence_length = 0U;
  return false;
}

static bool sequence_scanres_is_usable(uint8_t scanres)
{
  /* With two coils, simultaneous detection is an overlap region, not a
   * directional state. Keep multi-bit states when learning three coils. */
  return (sequence_channel_count != 2U) || ((scanres & 0x03U) != 0x03U);
}

static void sequence_runtime_process(uint8_t scanres)
{
  uint8_t mask = (uint8_t)((1U << sequence_channel_count) - 1U);
  uint8_t next;
  uint8_t previous;

  scanres &= mask;
  if (!sequence_scanres_is_usable(scanres)) {
    sequence_runtime_candidate_count = 0U;
    return;
  }
  if (scanres == sequence_runtime_candidate) {
    if (sequence_runtime_candidate_count < LCSENSE_SEQUENCE_STABLE_SCANS) {
      ++sequence_runtime_candidate_count;
    }
  } else {
    sequence_runtime_candidate = scanres;
    sequence_runtime_candidate_count = 1U;
  }
  if (sequence_runtime_candidate_count < LCSENSE_SEQUENCE_STABLE_SCANS) {
    return;
  }
  if (sequence_runtime_previous_valid
      && (scanres == sequence_runtime_previous)) {
    return;
  }
  sequence_runtime_previous = scanres;
  sequence_runtime_previous_valid = true;

  if (learned_sequence_index < 0) {
    for (uint8_t i = 0U; i < learned_sequence_length; ++i) {
      if (learned_sequence[i] == scanres) {
        learned_sequence_index = (int8_t)i;
        break;
      }
    }
    return;
  }

  next = (uint8_t)(((uint8_t)learned_sequence_index + 1U)
                   % learned_sequence_length);
  previous = (uint8_t)(((uint8_t)learned_sequence_index
                        + learned_sequence_length - 1U)
                       % learned_sequence_length);
  if (scanres == learned_sequence[next]) {
    learned_sequence_index = (int8_t)next;
    if (next == 0U) {
      app_request_step(1);
    }
  } else if (scanres == learned_sequence[previous]) {
    learned_sequence_index = (int8_t)previous;
    if ((uint8_t)learned_sequence_index == learned_sequence_length - 1U) {
      app_request_step(-1);
    }
  } else {
    /* Re-synchronize after skipped or noisy SCANRES values. */
    learned_sequence_index = -1;
    for (uint8_t i = 0U; i < learned_sequence_length; ++i) {
      if (learned_sequence[i] == scanres) {
        learned_sequence_index = (int8_t)i;
        break;
      }
    }
  }
}

static void sequence_channels_apply(uint8_t channel_count)
{
  LESENSE_ScanStop();
  while ((LESENSE_StatusGet() & LESENSE_STATUS_RUNNING) != 0U) {
  }
  LESENSE_DecoderStop();
  LESENSE_IntDisable(LESENSE_IEN_DEC);
  sequence_channel_count = channel_count;
  for (uint8_t channel = 0U; channel < LCSENSE_CHANNEL_COUNT; ++channel) {
    LESENSE_ChannelEnable(channel, channel < channel_count, true);
  }
  while (LESENSE->SYNCBUSY != 0U) {
  }
  LESENSE_ResultBufferClear();
  LESENSE_IntClear(_LESENSE_IF_MASK);
  result_channel_index = 0U;
  LESENSE_IntEnable(LESENSE_IEN_SCANDONE | LESENSE_IEN_RESOF);
  LESENSE_ScanStart();
}
static void lesense_counter_evaluation_init(void)
{
  LESENSE_ChannelThresSet(LCSENSE_CHANNEL0,
                          LCSENSE_ACMP_COUNT_THRESHOLD,
                          settings.measure_threshold[LCSENSE_CHANNEL0]);

  LESENSE_ChannelThresSet(LCSENSE_CHANNEL1,
                          LCSENSE_ACMP_COUNT_THRESHOLD,
                          settings.measure_threshold[LCSENSE_CHANNEL1]);

  LESENSE_ChannelThresSet(LCSENSE_CHANNEL2,
                          LCSENSE_ACMP_COUNT_THRESHOLD,
                          settings.measure_threshold[LCSENSE_CHANNEL2]);
}

static void lesense_sliding_window_evaluation_init(void)
{
  LESENSE_ChannelSlidingWindow(LCSENSE_CHANNEL0,
                               settings.measure_window_size,
                               settings.measure_window_init[0]);

  LESENSE_ChannelSlidingWindow(LCSENSE_CHANNEL1,
                               settings.measure_window_size,
                               settings.measure_window_init[1]);

  LESENSE_ChannelSlidingWindow(LCSENSE_CHANNEL2,
                               settings.measure_window_size,
                               settings.measure_window_init[2]);
}

static void lesense_evaluation_init(void)
{
  if (settings.measure_evaluation == LCSENSE_EVAL_COUNTER) {
    lesense_counter_evaluation_init();
  } else {
    lesense_sliding_window_evaluation_init();
  }
}

static void lesense_init(void)
{
  LESENSE_Init_TypeDef init = LESENSE_INIT_DEFAULT;
  LESENSE_DecCtrlDesc_TypeDef decoder = LESENSE_DECCTRL_DESC_DEFAULT;
  LESENSE_ChAll_TypeDef channels = LESENSE_SCAN_CONF_DEFAULT;
  LESENSE_ChDesc_TypeDef channel = LESENSE_CH_CONF_DEFAULT;
  static const uint8_t sensor_pins[LCSENSE_CHANNEL_COUNT] = {
    LCSENSE_SENSOR0_PIN,
    LCSENSE_SENSOR1_PIN,
    LCSENSE_SENSOR2_PIN,
  };

  init.coreCtrl.scanStart = lesenseScanStartPeriodic;
  init.coreCtrl.debugRun = true;
  /* Store only per-channel samples in FIFO, never the extra SCANRES word. */
  init.coreCtrl.storeScanRes = false;

  /*
   * LESENSE selects the positive input for each scan. Keep the ACMP
   * VREFDIV setting in acmp_init() as the fixed comparator threshold.
   */
  init.perCtrl.acmp0Mode = lesenseACMPModeMux;
  init.perCtrl.dacScan = true;
  init.perCtrl.dacStartupHalf = true;
  decoder.intMap = false;
  init.decCtrl = decoder;

  LESENSE_Init(&init, true);
  LESENSE->EN_CLR = LESENSE_EN_EN;
while ((LESENSE->EN & _LESENSE_EN_DISABLING_MASK) != 0U) {
}

LESENSE->TIMCTRL = (LESENSE->TIMCTRL
                    & ~_LESENSE_TIMCTRL_AUXPRESC_MASK)
                   | LESENSE_TIMCTRL_AUXPRESC_DIV4;

LESENSE->EN_SET = LESENSE_EN_EN;
while (LESENSE->SYNCBUSY != 0U) {
}
  lesense_decoder_init();

  channel.enaScanCh = true;
  channel.enaPin = true;
  channel.enaInt = true;
  channel.chPinExMode = lesenseChPinExLow;
  channel.chPinIdleMode = lesenseChPinIdleDACC;
  channel.useAltEx = false;
  channel.shiftRes = true;
  channel.invRes = false;
  /* Store the raw counter source, not the post-evaluation value. */
  channel.storeCntRes = lesenseStoreSampleDataSrc;
  channel.exClk = lesenseClkHF;
  channel.sampleClk = lesenseClkHF;
  channel.exTime = LCSENSE_EXCITATION_TICKS;
  channel.sampleDelay = settings.measure_delay_ticks;
  channel.measDelay = 0U;
  channel.acmpThres = LCSENSE_ACMP_COUNT_THRESHOLD;
  channel.sampleMode = lesenseSampleModeCounter;
  channel.intMode = lesenseSetIntPosEdge;
  channel.cntThres = LCSENSE_REBOUND_COUNT;
  channel.compMode = lesenseCompModeLess;
  channel.evalMode = lesenseEvalModeThreshold;
  for (uint8_t channel_index = 0U;
       channel_index < LCSENSE_CHANNEL_COUNT;
       ++channel_index) {
    channel.offset = sensor_pins[channel_index];
    channels.Ch[channel_index] = channel;
  }
  LESENSE_ChannelAllConfig(&channels);

  while (LESENSE->SYNCBUSY != 0U) {
  }
  lesense_evaluation_init();
  while (LESENSE->SYNCBUSY != 0U) {
  }
  
LESENSE_IntClear(_LESENSE_IF_MASK);
LESENSE_IntEnable(LESENSE_IEN_SCANDONE | LESENSE_IEN_RESOF
                  | LESENSE_IEN_DEC);
NVIC_ClearPendingIRQ(LESENSE_IRQn);
NVIC_EnableIRQ(LESENSE_IRQn);

LESENSE->CMD_SET = LESENSE_CMD_DECODE;
LESENSE_ScanStart();
debug_ch0_timing = LESENSE->CH[LCSENSE_CHANNEL0].TIMING;
}

static void lcsense_calibration_vref_set(uint8_t vref_div)
{
  acmp_vref_set(vref_div, settings.calibration_vref_source);
}

static void lcsense_calibration_delay_set(uint8_t sample_delay)
{
  for (uint8_t channel = 0U;
       channel < LCSENSE_CHANNEL_COUNT;
       ++channel) {
    LESENSE_ChannelTimingSet(channel,
                             LCSENSE_EXCITATION_TICKS,
                             sample_delay,
                             0U);
  }

  while (LESENSE->SYNCBUSY != 0U) {
  }
}

static void measurement_settings_apply(void)
{
  LESENSE_ScanStop();
  while ((LESENSE_StatusGet() & LESENSE_STATUS_RUNNING) != 0U) {
  }
  LESENSE_DecoderStop();
  lesense_decoder_init();
  acmp_vref_set(settings.measure_vref_div,
                settings.measure_vref_source);
  lcsense_calibration_delay_set(settings.measure_delay_ticks);
  (void)LESENSE_ScanFreqSet(0U, settings.measure_scan_rate_hz);

  lesense_evaluation_init();

  for (uint8_t channel = 0U; channel < LCSENSE_CHANNEL_COUNT; ++channel) {
    LESENSE_ChannelEnable(channel, true, true);
  }
  sequence_channel_count = LCSENSE_CHANNEL_COUNT;

  LESENSE_ResultBufferClear();
  LESENSE_IntClear(_LESENSE_IF_MASK);
  result_channel_index = 0U;
  LESENSE->CMD_SET = LESENSE_CMD_DECODE;
  LESENSE_IntEnable(LESENSE_IEN_DEC);
  LESENSE_ScanStart();

  if (learned_sequence_length != 0U) {
    sequence_channels_apply(learned_channel_count);
  }
}

static void measurement_sleep_start(void)
{
  measurement_settings_apply();
  segment_lcd_show_count(lcsense_detection_count_get());
  printf("Measurement active in EM2. VCOM RX is configured for 9600 baud.\r\n");
  (void)fflush(stdout);

  /* Low-frequency EUSART RX DMA wakes from EM2; no separate GPIO wake is needed. */
  app_set_measurement_sleep(true);
}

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

static void sequence_learning_start(uint8_t channel_count)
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
      printf("%sNo repeating SCANRES sequence found in %u transitions. Captured masks:",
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

static void lcsense_calibration_measure_point(
  uint8_t vref,
  uint8_t delay,
  uint8_t channel_count,
  uint16_t average[LCSENSE_CHANNEL_COUNT])
{
  lcsense_calibration_vref_set(vref);
  lcsense_calibration_delay_set(delay);
  for (uint8_t channel = 0U; channel < LCSENSE_CHANNEL_COUNT; ++channel) {
    average[channel] = 0U;
  }

  for (uint8_t channel = 0U; channel < channel_count; ++channel) {
    for (uint8_t other = 0U; other < LCSENSE_CHANNEL_COUNT; ++other) {
      LESENSE_ChannelEnable(other, false, true);
    }
    LESENSE_ChannelEnable(channel, true, true);
    while (LESENSE->SYNCBUSY != 0U) {
    }

    LESENSE_ResultBufferClear();
    LESENSE_IntClear(LESENSE_IF_SCANDONE | LESENSE_IF_RESOF);
    calibration_channel = channel;
    calibration_sum[channel] = 0U;
    calibration_samples = 0U;
    calibration_active = true;
    calibration_collecting = true;
    LESENSE_ScanStart();
    while (calibration_active) {
    }
    LESENSE_ScanStop();
    while ((LESENSE_StatusGet() & LESENSE_STATUS_RUNNING) != 0U) {
    }
    calibration_active = false;
    calibration_collecting = false;
    average[channel] = (uint16_t)(calibration_sum[channel]
                                  / settings.calibration_samples);
  }
}

/* Measure the stationary target over VREF and delay settings. Auto mode
 * selects the shortest delay with at least 90% of the best observed margin,
 * then chooses the middle qualifying VREF and the midpoint count threshold. */
static bool lcsense_calibration_run(uint8_t channel_count, bool auto_select)
{
  uint16_t average[LCSENSE_CHANNEL_COUNT];
  uint16_t delay_margin[256] = { 0U };
  uint16_t best_margin = 0U;
  uint8_t selected_delay = 0U;
  uint8_t selected_vref = 0U;
  uint8_t qualifying_vrefs[64];
  uint8_t qualifying_count = 0U;
  bool selected = !auto_select;

  if ((channel_count < 2U) || (channel_count > LCSENSE_CHANNEL_COUNT)) {
    return false;
  }
  LESENSE_ScanStop();
  while ((LESENSE_StatusGet() & LESENSE_STATUS_RUNNING) != 0U) {
  }
  LESENSE_DecoderStop();
  LESENSE_IntClear(_LESENSE_IF_MASK);
  LESENSE_ResultBufferClear();
  (void)LESENSE_ScanFreqSet(0U, settings.calibration_scan_rate_hz);

  printf("vref_source,vref_div,delay_ticks,delay_ns,ch0,ch1,ch2,free_ch,free_count,damped_count,delta\r\n");
  (void)fflush(stdout);

  for (uint16_t vref = settings.calibration_vref_min;
       vref <= settings.calibration_vref_max;
       vref += settings.calibration_vref_step) {
    for (uint16_t delay = settings.calibration_delay_min;
         delay <= settings.calibration_delay_max;
         delay += settings.calibration_delay_step) {
      uint8_t free_channel = 0U;
      uint16_t free_count;
      uint16_t damped_count;

      lcsense_calibration_measure_point((uint8_t)vref,
                                        (uint8_t)delay,
                                        channel_count,
                                        average);
      free_count = average[0];
      damped_count = average[0];
      for (uint8_t channel = 1U; channel < channel_count; ++channel) {
        if (average[channel] > free_count) {
          free_count = average[channel];
          free_channel = channel;
        }
        if (average[channel] < damped_count) {
          damped_count = average[channel];
        }
      }
      uint16_t margin = (uint16_t)(free_count - damped_count);
      if (margin > delay_margin[delay]) {
        delay_margin[delay] = margin;
      }
      if (margin > best_margin) {
        best_margin = margin;
      }
      printf("%s,%u,%u,%lu,%u,%u,%u,%u,%u,%u,%u\r\n",
             vref_source_name(settings.calibration_vref_source),
             vref,
             delay,
             (unsigned long)(((uint32_t)delay + 1U) * 200U),
             average[0],
             average[1],
             average[2],
             free_channel,
             free_count,
             damped_count,
             margin);
      (void)fflush(stdout);
    }
  }

  if (auto_select && (best_margin != 0U)) {
    bool delay_found = false;
    for (uint16_t delay = settings.calibration_delay_min;
         delay <= settings.calibration_delay_max;
         delay += settings.calibration_delay_step) {
      if (((uint32_t)delay_margin[delay] * 100U)
          >= ((uint32_t)best_margin * 90U)) {
        selected_delay = (uint8_t)delay;
        delay_found = true;
        break;
      }
    }

    if (delay_found) {
      uint16_t best_delay_margin = delay_margin[selected_delay];
      for (uint16_t vref = settings.calibration_vref_min;
           vref <= settings.calibration_vref_max;
           vref += settings.calibration_vref_step) {
        uint8_t free_channel = 0U;
        uint16_t free_count;
        uint16_t damped_count;
        uint16_t margin;

        lcsense_calibration_measure_point((uint8_t)vref,
                                          selected_delay,
                                          channel_count,
                                          average);
        free_count = average[0];
        damped_count = average[0];
        for (uint8_t channel = 1U; channel < channel_count; ++channel) {
          if (average[channel] > free_count) {
            free_count = average[channel];
            free_channel = channel;
          }
          if (average[channel] < damped_count) {
            damped_count = average[channel];
          }
        }
        (void)free_channel;
        margin = (uint16_t)(free_count - damped_count);
        if (((uint32_t)margin * 100U)
            >= ((uint32_t)best_delay_margin * 90U)) {
          qualifying_vrefs[qualifying_count++] = (uint8_t)vref;
        }
      }
      if (qualifying_count != 0U) {
        selected_vref = qualifying_vrefs[(qualifying_count - 1U) / 2U];
        lcsense_calibration_measure_point(selected_vref,
                                          selected_delay,
                                          channel_count,
                                          average);
        uint16_t free_count = average[0];
        uint16_t damped_count = average[0];
        for (uint8_t channel = 1U; channel < channel_count; ++channel) {
          if (average[channel] > free_count) {
            free_count = average[channel];
          }
          if (average[channel] < damped_count) {
            damped_count = average[channel];
          }
        }
        if (free_count > damped_count) {
          uint16_t threshold = (uint16_t)(((uint32_t)free_count
                                           + damped_count + 1U) / 2U);
          settings.measure_vref_source = settings.calibration_vref_source;
          settings.measure_vref_div = selected_vref;
          settings.measure_delay_ticks = selected_delay;
          settings.measure_evaluation = LCSENSE_EVAL_COUNTER;
          for (uint8_t channel = 0U;
               channel < LCSENSE_CHANNEL_COUNT;
               ++channel) {
            settings.measure_threshold[channel] = threshold;
            settings.measure_window_init[channel] = threshold;
          }
          selected = true;
          printf("AUTO selected: vref=%u delay=%u ticks threshold=%u margin=%u; shortest delay within 90%% of best margin.\r\n",
                 selected_vref,
                 selected_delay,
                 threshold,
                 (uint16_t)(free_count - damped_count));
        }
      }
    }
  }

  acmp_vref_set(settings.measure_vref_div,
                settings.measure_vref_source);
  lcsense_calibration_delay_set(settings.measure_delay_ticks);
  (void)LESENSE_ScanFreqSet(0U, settings.measure_scan_rate_hz);
  for (uint8_t channel = 0U; channel < LCSENSE_CHANNEL_COUNT; ++channel) {
    if (settings.measure_evaluation == LCSENSE_EVAL_COUNTER) {
      LESENSE_ChannelThresSet(channel,
                              LCSENSE_ACMP_COUNT_THRESHOLD,
                              settings.measure_threshold[channel]);
    } else {
      LESENSE_ChannelSlidingWindow(channel,
                                   settings.measure_window_size,
                                   settings.measure_window_init[channel]);
    }
  }
  for (uint8_t channel = 0U; channel < LCSENSE_CHANNEL_COUNT; ++channel) {
    LESENSE_ChannelEnable(channel, true, true);
  }
  while (LESENSE->SYNCBUSY != 0U) {
  }
  LESENSE_ResultBufferClear();
  LESENSE_IntClear(_LESENSE_IF_MASK);
  result_channel_index = 0U;
  LESENSE->CMD_SET = LESENSE_CMD_DECODE;
  LESENSE_ScanStart();
  if (learned_sequence_length != 0U) {
    sequence_channels_apply(learned_channel_count);
  }
  return selected;
}

void lcsense_app_init(void)
{
  settings = default_settings;
  clock_init();
  gpio_init();
  vdac_init();
  acmp_init();
  lesense_init();
  (void)sl_cli_command_add_command_group(sl_cli_default_handle,
                                         &root_command_group);
}
