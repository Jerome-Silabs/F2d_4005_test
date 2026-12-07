#include <stdbool.h>
#include <stdint.h>

#include "em_cmu.h"
#include "em_lcd.h"
#include "sl_sleeptimer.h"
#include "segment_lcd_app.h"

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

enum {
  GLYPH_C = SEG_A | SEG_D | SEG_E | SEG_F,
  GLYPH_A = SEG_A | SEG_B | SEG_C | SEG_E | SEG_F | SEG_G,
  GLYPH_L = SEG_D | SEG_E | SEG_F,
};

static const uint8_t digit_patterns[10] = {
  SEG_A | SEG_B | SEG_C | SEG_D | SEG_E | SEG_F,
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

typedef struct {
  uint8_t com;
  uint8_t segment_line;
} lcd_electrode_t;

/* Exact digit-segment electrode routing from the BRD4277A schematic.
 * Each entry is { COM index, segment-line index }, where COM0..COM3 are the
 * schematic COM1..COM4 and segment-line indices map to SEG1, SEG12, SEG3,
 * SEG16, SEG5, SEG6, SEG8 respectively. */
static const lcd_electrode_t digit_electrodes[4][7] = {
  { { 3U, 0U }, { 2U, 1U }, { 0U, 1U }, { 0U, 0U }, { 1U, 0U }, { 2U, 0U }, { 1U, 1U } },
  { { 3U, 3U }, { 2U, 2U }, { 0U, 2U }, { 0U, 3U }, { 1U, 3U }, { 2U, 3U }, { 1U, 2U } },
  { { 3U, 5U }, { 2U, 4U }, { 0U, 4U }, { 0U, 5U }, { 1U, 5U }, { 2U, 5U }, { 1U, 4U } },
  { { 3U, 6U }, { 3U, 4U }, { 3U, 1U }, { 0U, 6U }, { 1U, 6U }, { 2U, 6U }, { 3U, 2U } }
};

typedef enum {
  LCD_TEST_STOPPED,
  LCD_TEST_SEGMENTS,
  LCD_TEST_NUMBERS
} lcd_test_phase_t;

static lcd_test_phase_t lcd_test_phase;
static uint8_t lcd_test_index;
static uint8_t lcd_test_digit;
static uint32_t lcd_test_next_update;

static void display_digit_masks(const uint8_t glyphs[4])
{
  uint32_t com_bits[4] = { 0U, 0U, 0U, 0U };

  for (uint8_t digit = 0U; digit < 4U; ++digit) {
    for (uint8_t segment = 0U; segment < 7U; ++segment) {
      if ((glyphs[digit] & (1U << segment)) != 0U) {
        const lcd_electrode_t electrode = digit_electrodes[digit][segment];
        com_bits[electrode.com] |= lcd_segment_bits[electrode.segment_line];
      }
    }
  }

  for (uint8_t com = 0U; com < 4U; ++com) {
    LCD_SegmentSetLow(com, lcd_segment_mask, com_bits[com]);
  }
}

static void lcd_test_show_segment(uint8_t digit, uint8_t segment)
{
  uint8_t glyphs[4] = { 0U, 0U, 0U, 0U };
  glyphs[digit] = (uint8_t)(1U << segment);
  display_digit_masks(glyphs);
}

static void lcd_test_show_number(uint8_t digit)
{
  const uint8_t glyph = digit_patterns[digit];
  const uint8_t glyphs[4] = { glyph, glyph, glyph, glyph };
  display_digit_masks(glyphs);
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

  /* Synchronize COM3 last after updating all segment data. */
  LCD_SyncStart(true, lcdLoadAddrSegd3);
  segment_lcd_show_zero();
}

void segment_lcd_show_zero(void)
{
  const uint8_t glyphs[4] = {
    digit_patterns[0], digit_patterns[0], digit_patterns[0], digit_patterns[0]
  };
  display_digit_masks(glyphs);
}

void segment_lcd_show_count(int32_t count)
{
  uint8_t glyphs[4];
  uint32_t magnitude;

  if (count < 0) {
    magnitude = (uint32_t)(-(int64_t)count) % 1000U;
    glyphs[0] = SEG_G;
    glyphs[1] = digit_patterns[(magnitude / 100U) % 10U];
    glyphs[2] = digit_patterns[(magnitude / 10U) % 10U];
    glyphs[3] = digit_patterns[magnitude % 10U];
  } else {
    magnitude = (uint32_t)count % 10000U;
    glyphs[0] = digit_patterns[(magnitude / 1000U) % 10U];
    glyphs[1] = digit_patterns[(magnitude / 100U) % 10U];
    glyphs[2] = digit_patterns[(magnitude / 10U) % 10U];
    glyphs[3] = digit_patterns[magnitude % 10U];
  }
  display_digit_masks(glyphs);
}

void segment_lcd_show_calibration(void)
{
  const uint8_t glyphs[4] = { GLYPH_C, GLYPH_A, GLYPH_L, 0U };
  display_digit_masks(glyphs);
}

void segment_lcd_test_start(void)
{
  uint32_t interval_ticks = 1U;
  lcd_test_phase = LCD_TEST_SEGMENTS;
  lcd_test_index = 0U;
  lcd_test_digit = 0U;
  (void)sl_sleeptimer_ms32_to_tick(250U, &interval_ticks);
  lcd_test_next_update = sl_sleeptimer_get_tick_count() + interval_ticks;
  lcd_test_show_segment(lcd_test_digit, lcd_test_index);
}

void segment_lcd_test_stop(void)
{
  lcd_test_phase = LCD_TEST_STOPPED;
  segment_lcd_show_zero();
}

bool segment_lcd_test_is_active(void)
{
  return lcd_test_phase != LCD_TEST_STOPPED;
}

void segment_lcd_test_process_action(void)
{
  const uint32_t now = sl_sleeptimer_get_tick_count();
  uint32_t interval_ticks = 1U;

  if ((lcd_test_phase == LCD_TEST_STOPPED)
      || ((int32_t)(now - lcd_test_next_update) < 0)) {
    return;
  }

  if (lcd_test_phase == LCD_TEST_SEGMENTS) {
    if (lcd_test_index < 6U) {
      ++lcd_test_index;
      lcd_test_show_segment(lcd_test_digit, lcd_test_index);
      (void)sl_sleeptimer_ms32_to_tick(250U, &interval_ticks);
    } else if (lcd_test_digit < 3U) {
      ++lcd_test_digit;
      lcd_test_index = 0U;
      lcd_test_show_segment(lcd_test_digit, lcd_test_index);
      (void)sl_sleeptimer_ms32_to_tick(250U, &interval_ticks);
    } else {
      lcd_test_phase = LCD_TEST_NUMBERS;
      lcd_test_index = 1U;
      lcd_test_show_number(lcd_test_index);
      (void)sl_sleeptimer_ms32_to_tick(500U, &interval_ticks);
    }
  } else if (lcd_test_index < 9U) {
    ++lcd_test_index;
    lcd_test_show_number(lcd_test_index);
    (void)sl_sleeptimer_ms32_to_tick(500U, &interval_ticks);
  } else {
    lcd_test_phase = LCD_TEST_SEGMENTS;
    lcd_test_index = 0U;
    lcd_test_digit = 0U;
    lcd_test_show_segment(lcd_test_digit, lcd_test_index);
    (void)sl_sleeptimer_ms32_to_tick(250U, &interval_ticks);
  }
  lcd_test_next_update = now + interval_ticks;
}
