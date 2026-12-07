/***************************************************************************//**
 * @file app_lcsense_config.h
 * @brief Hardware and tuning constants for BRD4401A A02 on BRD4005A.
 ******************************************************************************/

#ifndef APP_LCSENSE_CONFIG_H
#define APP_LCSENSE_CONFIG_H

#define LCSENSE_CALIBRATION_VREF_MIN_DEFAULT       38U
#define LCSENSE_CALIBRATION_VREF_MAX_DEFAULT       51U
#define LCSENSE_CALIBRATION_VREF_STEP_DEFAULT      2U
#define LCSENSE_CALIBRATION_DELAY_MIN_DEFAULT      0x60U
#define LCSENSE_CALIBRATION_DELAY_MAX_DEFAULT      0xA0U
#define LCSENSE_CALIBRATION_DELAY_STEP_DEFAULT     5U
#define LCSENSE_CALIBRATION_SAMPLES_DEFAULT        8U
#define LCSENSE_CALIBRATION_SCAN_RATE_DEFAULT      25U
#define LCSENSE_SEQUENCE_CAPTURE_MAX               128U
#define LCSENSE_SEQUENCE_PATTERN_MAX               16U
#define LCSENSE_SEQUENCE_STABLE_SCANS              1U
#define LCSENSE_VREF_SOURCE_2V5                    0U
#define LCSENSE_VREF_SOURCE_1V25                   1U

#define LCSENSE_EVAL_COUNTER                      0U
#define LCSENSE_EVAL_SLIDING_WINDOW               2U

/* Select one mode. */
#define LCSENSE_EVALUATION_MODE                   LCSENSE_EVAL_SLIDING_WINDOW

/* Used only in sliding-window mode. */
#define LCSENSE_SLIDING_WINDOW_SIZE               1U

/* Initial no-metal rebound counts: tune independently per LC. */
#define LCSENSE_SLIDING_INIT_CH0                  9U
#define LCSENSE_SLIDING_INIT_CH1                  9U
#define LCSENSE_SLIDING_INIT_CH2                  9U

#define LCSENSE_CHANNEL_COUNT                     3U
#define LCSENSE_CHANNEL0                          0U
#define LCSENSE_CHANNEL1                          1U
#define LCSENSE_CHANNEL2                          2U
#define LCSENSE_SENSOR_PORT                       gpioPortA
#define LCSENSE_SENSOR0_PIN                       3U
#define LCSENSE_SENSOR1_PIN                       4U
#define LCSENSE_SENSOR2_PIN                       5U

#define LCSENSE_EXCITE_PORT                       gpioPortB
#define LCSENSE_EXCITE_PIN                        0U
#define LCSENSE_VDAC_MILLIVOLTS                   1400U
#define LCSENSE_VDAC_REFERENCE_MILLIVOLTS         2500U
#define LCSENSE_VDAC_CODE                         \
  ((LCSENSE_VDAC_MILLIVOLTS * 4095U               \
    + (LCSENSE_VDAC_REFERENCE_MILLIVOLTS / 2U))   \
   / LCSENSE_VDAC_REFERENCE_MILLIVOLTS)

#define LCSENSE_ACMP_VREF_DIV                     44U
#define LCSENSE_ACMP_COUNT_THRESHOLD              0U

#define LCSENSE_EXCITATION_TICKS                  4U
#define LCSENSE_NINTH_REBOUND_DELAY_TICKS         151U
#define LCSENSE_REBOUND_COUNT                     9U
#define LCSENSE_SCAN_RATE_HZ                      10U

#define LCSENSE_CALIBRATION_SAMPLES               16U
#define LCSENSE_CALIBRATION_RESULT_INDEX          8U
#define LCSENSE_CALIBRATION_MARGIN                4U

#define LCSENSE_MODE_BUTTON_PORT                  gpioPortC
#define LCSENSE_MODE_BUTTON_PIN                   7U
#define LCSENSE_MODE_BUTTON_INTERRUPT             7U

#define LCSENSE_THRESHOLD_DEFAULT                8U
#define LCSENSE_THRESHOLD_CH0                     LCSENSE_THRESHOLD_DEFAULT
#define LCSENSE_THRESHOLD_CH1                     LCSENSE_THRESHOLD_DEFAULT
#define LCSENSE_THRESHOLD_CH2                     LCSENSE_THRESHOLD_DEFAULT

#if (LCSENSE_EVALUATION_MODE != LCSENSE_EVAL_COUNTER) \
  && (LCSENSE_EVALUATION_MODE != LCSENSE_EVAL_SLIDING_WINDOW)
#error "Invalid default LCSENSE_EVALUATION_MODE"
#endif

#define LCSENSE_DETECTIONS_PER_GROUP              5U

#endif
