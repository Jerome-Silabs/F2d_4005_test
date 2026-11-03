#include <stdbool.h>
#include <stdint.h>

#include "em_cmu.h"
#include "em_lcd.h"
#include "sl_sleeptimer.h"

#define FIRST_VALUE 1111U
#define LAST_VALUE  9999U
#define VALUE_STEP  1111U

/* LCD glass routing from the BRD4005A LCD pin map:
 * COM0: A,D,E,F on SEG1; B,C,G on SEG12
 * COM1: A,D,E,F on SEG16; B,C,G on SEG3
 * COM2: A,D,E,F on SEG6; B,C,G on SEG5
 * COM3: A,D,E,F on SEG8; B on SEG5, C on SEG12, G on SEG3
 */
static const uint32_t com_segment_masks[4] = {
  (1UL << 1) | (1UL << 12),
  (1UL << 16) | (1UL << 3),
  (1UL << 6) | (1UL << 5),
  (1UL << 8) | (1UL << 5) | (1UL << 12) | (1UL << 3)
};

static const uint8_t digit_segments[10] = {
  0x3f, /* 0: A B C D E F */
  0x06, /* 1: B C */
  0x5b, /* 2: A B D E G */
  0x4f, /* 3: A B C D G */
  0x66, /* 4: B C F G */
  0x6d, /* 5: A C D F G */
  0x7d, /* 6: A C D E F G */
  0x07, /* 7: A B C */
  0x7f, /* 8: A B C D E F G */
  0x6f  /* 9: A B C D F G */
};

static uint16_t display_value = FIRST_VALUE;

static void display_number(uint16_t value)
{
  uint8_t digits[4];
  uint32_t segment_data[4] = { 0U, 0U, 0U, 0U };

  for (int i = 3; i >= 0; --i) {
    digits[i] = (uint8_t)(value % 10U);
    value = (uint16_t)(value / 10U);
  }

  for (uint8_t position = 0U; position < 4U; ++position) {
    const uint8_t segments = digit_segments[digits[position]];
    const bool a = (segments & (1U << 0)) != 0U;
    const bool b = (segments & (1U << 1)) != 0U;
    const bool c = (segments & (1U << 2)) != 0U;
    const bool d = (segments & (1U << 3)) != 0U;
    const bool e = (segments & (1U << 4)) != 0U;
    const bool f = (segments & (1U << 5)) != 0U;
    const bool g = (segments & (1U << 6)) != 0U;
    uint32_t mask;

    switch (position) {
      case 0U:
        mask = ((a || d || e || f) ? (1UL << 1) : 0U)
               | ((b || c || g) ? (1UL << 12) : 0U);
        break;
      case 1U:
        mask = ((a || d || e || f) ? (1UL << 16) : 0U)
               | ((b || c || g) ? (1UL << 3) : 0U);
        break;
      case 2U:
        mask = ((a || d || e || f) ? (1UL << 6) : 0U)
               | ((b || c || g) ? (1UL << 5) : 0U);
        break;
      default:
        mask = ((a || d || e || f) ? (1UL << 8) : 0U)
               | (b ? (1UL << 5) : 0U)
               | (c ? (1UL << 12) : 0U)
               | (g ? (1UL << 3) : 0U);
        break;
    }
    segment_data[position] = mask;
  }

  for (uint8_t com = 0U; com < 4U; ++com) {
    LCD_SegmentSetLow(com, com_segment_masks[com], segment_data[com]);
  }
}

void segment_lcd_app_init(void)
{
  const LCD_Init_TypeDef lcd_init = {
    .enable = true,
    .mux = lcdMuxQuadruplex,
    .bias = lcdBiasOneFourth,
    .wave = lcdWaveLowPower,
    .mode = lcdModeChargePump,
    .chargeRedistribution = lcdChargeRedistributionEnable,
    .frameRateDivider = LCD_DEFAULT_FRAME_RATE_DIV,
    .contrastLevel = LCD_DEFAULT_CONTRAST,
    .clockPrescaler = LCD_DEFAULT_CLOCK_PRESCALER
  };

  CMU_ClockEnable(cmuClock_LCD, true);
  /* FG2D gates the LCD charge-pump oscillator separately from the LCD block. */
  LCDRF->RFIMLCDCTRL_SET = LCDRF_RFIMLCDCTRL_LCDCPXOEN;
  LCD_Init(&lcd_init);

  LCD_SegmentEnable(1U, true);
  LCD_SegmentEnable(3U, true);
  LCD_SegmentEnable(5U, true);
  LCD_SegmentEnable(6U, true);
  LCD_SegmentEnable(8U, true);
  LCD_SegmentEnable(12U, true);
  LCD_SegmentEnable(16U, true);

  for (uint8_t com = 0U; com < 4U; ++com) {
    LCD_ComEnable(com, true);
  }

  display_number(display_value);
}

void segment_lcd_app_process_action(void)
{
  sl_sleeptimer_delay_millisecond(1000U);

  if (display_value >= LAST_VALUE) {
    display_value = FIRST_VALUE;
  } else {
    display_value = (uint16_t)(display_value + VALUE_STEP);
  }

  display_number(display_value);
}
