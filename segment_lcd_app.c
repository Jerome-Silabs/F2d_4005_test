#include <stdbool.h>
#include <stdint.h>

#include "em_cmu.h"
#include "em_lcd.h"
#include "sl_sleeptimer.h"

#define LCD_CROSSPOINT_COUNT 28U
#define SEGMENT_STEP_MS      500U

/* The seven physical SEG lines, in the order used by each COM row. */
static const uint32_t lcd_segment_bits[7] = {
  1UL << 1, 1UL << 12, 1UL << 3, 1UL << 16,
  1UL << 5, 1UL << 6, 1UL << 8
};

static uint8_t active_crosspoint;

static void display_crosspoint(uint8_t crosspoint_index)
{
  const uint8_t active_com = crosspoint_index / 7U;
  const uint8_t active_seg = crosspoint_index % 7U;

  for (uint8_t com = 0U; com < 4U; ++com) {
    uint32_t mask = 0U;
    for (uint8_t seg = 0U; seg < 7U; ++seg) {
      mask |= lcd_segment_bits[seg];
    }
    const uint32_t bits = (com == active_com)
                          ? lcd_segment_bits[active_seg]
                          : 0U;
    LCD_SegmentSetLow(com, mask, bits);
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

  active_crosspoint = 0U;
  display_crosspoint(active_crosspoint);
}

void segment_lcd_app_process_action(void)
{
  sl_sleeptimer_delay_millisecond(SEGMENT_STEP_MS);
  active_crosspoint = (uint8_t)((active_crosspoint + 1U)
                                % LCD_CROSSPOINT_COUNT);
  display_crosspoint(active_crosspoint);
}
