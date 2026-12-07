#ifndef SEGMENT_LCD_APP_H
#define SEGMENT_LCD_APP_H

#include <stdint.h>
#include <stdbool.h>

void segment_lcd_app_init(void);
void segment_lcd_show_zero(void);
void segment_lcd_show_count(int32_t count);
void segment_lcd_show_calibration(void);
bool segment_lcd_test_is_active(void);
void segment_lcd_test_start(void);
void segment_lcd_test_stop(void);
void segment_lcd_test_process_action(void);

#endif
