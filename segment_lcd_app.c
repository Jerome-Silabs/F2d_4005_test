#include <stdbool.h>
#include <stdint.h>

#include "em_cmu.h"
#include "em_lcd.h"
#include "sl_udelay.h"

#define SEGMENT_STEP_US 2000000U

/* Physical LCD segment lines from the BRD4277A schematic. */
static const uint32_t lcd_segment_bits[7] = {
  1UL << 1, 1UL << 12, 1UL << 3, 1UL << 16,
  1UL << 5, 1UL << 6, 1UL << 8
};

static const uint32_t lcd_segment_mask =
  (1UL << 1) | (1UL << 12) | (1UL << 3) | (1UL << 16)
  | (1UL << 5) | (1UL << 6) | (1UL << 8);

enum {
  SEG_A = 1U << 0,
  SEG_B = 1U << 1,
  SEG_C = 1U << 2,
  SEG_D = 1U << 3,
  SEG_E = 1U << 4,
  SEG_F = 1U << 5,
  SEG_G = 1U << 6
};

static const uint8_t digit_patterns[10] = {
  0U,
  SEG_B | SEG_C,
  SEG_A | SEG_B | SEG_G | SEG_E | SEG_D,
  SEG_A | SEG_B | SEG_C | SEG_D | SEG_G,
  SEG_F | SEG_G | SEG_B | SEG_C,
  SEG_A | SEG_F | SEG_G | SEG_C | SEG_D,
  SEG_A | SEG_F | SEG_G | SEG_E | SEG_C | SEG_D,
  SEG_A | SEG_B | SEG_C,
  SEG_A | SEG_B | SEG_C | SEG_D | SEG_E | SEG_F | SEG_G,
  SEG_A | SEG_B | SEG_C | SEG_D | SEG_F | SEG_G
};

/* COM rows, in order, as wired on the BRD4277A LCD glass. */
static const uint8_t lcd_line_letters[4][7] = {
  { SEG_D, SEG_C, SEG_C, SEG_D, SEG_C, SEG_D, SEG_D },
  { SEG_E, SEG_G, SEG_G, SEG_E, SEG_G, SEG_E, SEG_E },
  { SEG_F, SEG_B, SEG_B, SEG_F, SEG_B, SEG_F, SEG_F },
  { SEG_A, SEG_C, SEG_G, SEG_A, SEG_B, SEG_A, SEG_A }
};

static uint8_t displayed_digit = 1U;

static void display_repeated_digit(uint8_t digit)
{
  const uint8_t glyph = digit_patterns[digit];

  for (uint8_t com = 0U; com < 4U; ++com) {
    uint32_t bits = 0U;
    for (uint8_t seg = 0U; seg < 7U; ++seg) {
      if ((glyph & lcd_line_letters[com][seg]) != 0U) {
        bits |= lcd_segment_bits[seg];
      }
    }
    LCD_SegmentSetLow(com, lcd_segment_mask, bits);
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
    .contrastLevel = 23U,
    .clockPrescaler = LCD_DEFAULT_CLOCK_PRESCALER
  };

  CMU_ClockEnable(cmuClock_LCD, true);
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

  /* COM3 is written last in display_repeated_digit(). Use that write to
   * synchronize all segment data from the bus clock domain into the LCD
   * peripheral clock domain on this Series 2 device.
   */
  LCD_SyncStart(true, lcdLoadAddrSegd3);

  displayed_digit = 1U;
  display_repeated_digit(displayed_digit);
}

void segment_lcd_app_process_action(void)
{
  sl_udelay_wait(SEGMENT_STEP_US);
  displayed_digit = (displayed_digit >= 9U) ? 1U : (uint8_t)(displayed_digit + 1U);
  display_repeated_digit(displayed_digit);
}
