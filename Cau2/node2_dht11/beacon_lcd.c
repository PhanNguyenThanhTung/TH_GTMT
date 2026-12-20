#include "beacon_lcd.h"

#include "sl_board_control.h"
#include "glib.h"
#include "dmd.h"

static GLIB_Context_t glibContext;
static bool lcd_initialized = false;

void beacon_lcd_init(void)
{
  if (sl_board_enable_display() != SL_STATUS_OK) {
    return;
  }
  if (DMD_init(0) != DMD_OK) {
    return;
  }
  if (GLIB_contextInit(&glibContext) != GLIB_OK) {
    return;
  }
  glibContext.backgroundColor = White;
  glibContext.foregroundColor = Black;
  GLIB_setFont(&glibContext, (GLIB_Font_t *)&GLIB_FontNarrow6x8);
  GLIB_clear(&glibContext);
  DMD_updateDisplay();
  lcd_initialized = true;
}

void beacon_lcd_clear(void)
{
  if (lcd_initialized) {
    GLIB_clear(&glibContext);
  }
}

void beacon_lcd_line(unsigned line_no, const char *text)
{
  if (lcd_initialized) {
    GLIB_drawStringOnLine(&glibContext,
                          text,
                          (uint8_t)line_no,
                          GLIB_ALIGN_LEFT,
                          5,
                          5,
                          true);
  }
}

void beacon_lcd_commit(void)
{
  if (lcd_initialized) {
    DMD_updateDisplay();
  }
}

bool beacon_lcd_ready(void)
{
  return lcd_initialized;
}
