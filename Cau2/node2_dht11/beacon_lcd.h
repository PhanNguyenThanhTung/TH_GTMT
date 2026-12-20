#ifndef DA_CAU2_BEACON_LCD_H
#define DA_CAU2_BEACON_LCD_H

#include <stdbool.h>

void beacon_lcd_init(void);
void beacon_lcd_clear(void);
void beacon_lcd_line(unsigned line_no, const char *text);
void beacon_lcd_commit(void);
bool beacon_lcd_ready(void);

#endif /* DA_CAU2_BEACON_LCD_H */
