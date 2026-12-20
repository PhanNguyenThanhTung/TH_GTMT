/***************************************************************************//**
 * @file app.c
 * @brief Core application logic for Cau 1 (Lab 1-5 style):
 *        AHT20 (I2C0) + GY-BME/BMP280 (SPI USART2) + Memory LCD + UART + BLE.
 ******************************************************************************/
#include "sl_component_catalog.h"
#include "em_common.h"
#include "em_system.h"
#include "app_assert.h"
#include "app_log.h"
#include "app_timer.h"
#include "sl_bluetooth.h"
#if defined(SL_CATALOG_GATT_CONFIGURATION_PRESENT)
#include "gatt_db.h"
#endif
#include "sl_iostream_init_usart_instances.h"
#include "sl_sleeptimer.h"
#include "sl_board_control.h"
#include "glib.h"
#include "dmd.h"
#include "app.h"
#include "custom_adv.h"
#include "protocol.h"
#include "sensors.h"
#include "sensor_math.h"
#include <stdio.h>
#include <string.h>

/*******************************************************************************
 ***************************  LOCAL VARIABLES   ********************************
 ******************************************************************************/
#define DA_BLE_DEVICE_NAME "BonChangLinhNguLam"

CustomAdv_t sData;

static app_timer_t sample_timer;
static app_timer_t lcd_timer;
static uint8_t advertising_set_handle = 0xffu;

static da_config cfg = { 1000u, 500u, 0u, 1u };
static da_parser parser;
static da_sample sample;
static GLIB_Context_t glibContext;

static bool ready = false;
static bool lcd_ok = false;
static bool adv_ok = false;
static bool session_ok = false;
static bool aht_was_valid = false;
static bool bme_was_valid = false;
static int32_t aht_filtered[2];
static int32_t bme_filtered[3];
static uint8_t last_set[DA_CONFIG_SIZE];
static uint16_t last_set_seq = 0u;
static bool have_set = false;

static uint32_t now_ms(void)
{
  uint64_t ms = 0u;
  (void)sl_sleeptimer_tick64_to_ms(sl_sleeptimer_get_tick_count64(), &ms);
  return (uint32_t)ms;
}

static void send_message(uint8_t type, uint16_t seq, const uint8_t *p, size_t n)
{
  uint8_t frame[DA_MAX_FRAME];
  size_t len = da_encode(type, seq, p, n, frame, sizeof(frame));
  if (len > 0u) {
    (void)sl_iostream_write(sl_iostream_vcom_handle, frame, len);
  }
}

static void send_config(uint16_t seq)
{
  uint8_t p[DA_CONFIG_SIZE];
  da_config_pack(&cfg, p);
  send_message(DA_CONFIG, seq, p, sizeof(p));
}

static void nack(uint16_t seq, uint8_t error)
{
  send_message(DA_NACK, seq, &error, 1u);
}

static sl_status_t apply_adv_interval(uint32_t ms, bool restart)
{
  sl_status_t sc;
  uint32_t units_max = (ms * 8u) / 5u;
  uint32_t units_min = (units_max * 4u) / 5u;
  if (units_min < 0x20u) {
    units_min = 0x20u;
  }
  if (units_max <= units_min) {
    units_max = units_min + 1u;
  }

  /* Per sl_bt_api.h, timing changes take effect when advertising is next enabled. */
  if (restart && adv_ok) {
    (void)sl_bt_advertiser_stop(advertising_set_handle);
  }

  sc = sl_bt_advertiser_set_timing(advertising_set_handle,
                                   units_min,
                                   units_max,
                                   0u,
                                   0u);
  if (sc != SL_STATUS_OK) {
    return sc;
  }

  if (restart) {
    start_adv(&sData, advertising_set_handle);
    adv_ok = true;
  }
  return SL_STATUS_OK;
}

static void lcd_line(uint8_t line_no, const char *text)
{
  GLIB_drawStringOnLine(&glibContext,
                        text,
                        line_no,
                        GLIB_ALIGN_LEFT,
                        5,
                        5,
                        true);
}

static void format_decimal_x100(char *dst,
                                size_t cap,
                                const char *prefix,
                                int64_t val_x100,
                                const char *suffix)
{
  uint64_t abs_v = (val_x100 < 0) ? (uint64_t)(-val_x100) : (uint64_t)val_x100;
  snprintf(dst, cap, "%s%s%lu.%02lu%s",
           prefix,
           (val_x100 < 0) ? "-" : "",
           (unsigned long)(abs_v / 100u),
           (unsigned long)(abs_v % 100u),
           suffix);
}

/* Display on Memory LCD in decimal format:
 * Ten thiet bi -> Cam bien 1 (AHT20) -> Cam bien 2 (BMP/BME280) -> Chu ky do/BLE */
static void lcd_show_device_sensors(void)
{
  char b[32];

  GLIB_clear(&glibContext);
  lcd_line(0u, DA_BLE_DEVICE_NAME);

  if (sample.aht_status == DA_SENSOR_OK) {
    lcd_line(1u, "AHT20 (I2C):");
    format_decimal_x100(b, sizeof(b), "  T : ", sample.aht_temp, " C");
    lcd_line(2u, b);
    format_decimal_x100(b, sizeof(b), "  RH: ", (int64_t)sample.aht_rh, " %");
    lcd_line(3u, b);
  } else {
    snprintf(b, sizeof(b), "AHT20: ERR (%u)", (unsigned)sample.aht_status);
    lcd_line(1u, b);
    lcd_line(2u, "  T : --");
    lcd_line(3u, "  RH: --");
  }

  if (sample.bme_status == DA_SENSOR_OK) {
    snprintf(b, sizeof(b), "%s (SPI):", da_bme280_chip_name(sample.bme_chip_id));
    lcd_line(4u, b);
    format_decimal_x100(b, sizeof(b), "  T : ", sample.bme_temp, " C");
    lcd_line(5u, b);
    format_decimal_x100(b, sizeof(b), "  P : ", (int64_t)sample.bme_press_pa, " hPa");
    lcd_line(6u, b);
    if (sample.bme_chip_id == DA_CHIP_ID_BME280) {
      format_decimal_x100(b, sizeof(b), "  RH: ", (int64_t)sample.bme_rh, " %");
      lcd_line(7u, b);
    }
  } else {
    snprintf(b, sizeof(b), "%s: ERR (%u)",
             da_bme280_chip_name(sample.bme_chip_id),
             (unsigned)sample.bme_status);
    lcd_line(4u, b);
    lcd_line(5u, "  T : --");
    lcd_line(6u, "  P : -- hPa");
  }

  snprintf(b, sizeof(b), "Sample: %lu ms", (unsigned long)cfg.sample_ms);
  lcd_line(8u, b);
  snprintf(b, sizeof(b), "BLE: %lu ms %s", (unsigned long)cfg.adv_ms, adv_ok ? "ON" : "ERR");
  lcd_line(9u, b);
  snprintf(b, sizeof(b), "Flt:%u  Seq:%lu", (unsigned)cfg.filter, (unsigned long)sample.sequence);
  lcd_line(10u, b);

  DMD_updateDisplay();
}

static void draw_lcd(void)
{
  lcd_show_device_sensors();
}

static void apply_filter(void)
{
  if (sample.aht_status == DA_SENSOR_OK) {
    int32_t vals[2] = { sample.aht_temp, (int32_t)sample.aht_rh };
    for (unsigned i = 0u; i < 2u; i++) {
      if (cfg.filter && aht_was_valid) {
        aht_filtered[i] = (3 * aht_filtered[i] + vals[i]) / 4;
      } else {
        aht_filtered[i] = vals[i];
      }
    }
    aht_was_valid = true;
    if (cfg.filter) {
      sample.aht_temp = (int16_t)aht_filtered[0];
      sample.aht_rh = (uint16_t)aht_filtered[1];
    }
  } else {
    aht_was_valid = false;
  }

  if (sample.bme_status == DA_SENSOR_OK) {
    int32_t vals[3] = { sample.bme_temp, (int32_t)sample.bme_press_pa, (int32_t)sample.bme_rh };
    for (unsigned i = 0u; i < 3u; i++) {
      if (cfg.filter && bme_was_valid) {
        bme_filtered[i] = (3 * bme_filtered[i] + vals[i]) / 4;
      } else {
        bme_filtered[i] = vals[i];
      }
    }
    bme_was_valid = true;
    if (cfg.filter) {
      sample.bme_temp = (int16_t)bme_filtered[0];
      sample.bme_press_pa = (uint32_t)bme_filtered[1];
      sample.bme_rh = (uint16_t)bme_filtered[2];
    }
  } else {
    bme_was_valid = false;
  }

  sample.flags = cfg.filter;
}

static void sample_timer_cb(app_timer_t *timer, void *data)
{
  uint8_t packed[DA_SAMPLE_SIZE];
  uint32_t now = now_ms();

  (void)timer;
  (void)data;

  if (!ready || !session_ok) {
    return;
  }

  sensors_begin(now);
  sensors_process(now);
  sensors_result(&sample);

  sample.sequence++;
  sample.uptime_ms = now;
  apply_filter();

  da_sample_pack(&sample, packed);
  send_message(DA_SAMPLE, (uint16_t)sample.sequence, packed, sizeof(packed));

  update_adv_data(&sData, advertising_set_handle, &sample);
  app_log("Seq=%lu AHT(%u):T=%d RH=%u | %s(%u):T=%d P=%luPa RH=%u\r\n",
          (unsigned long)sample.sequence,
          (unsigned)sample.aht_status,
          (int)sample.aht_temp,
          (unsigned)sample.aht_rh,
          da_bme280_chip_name(sample.bme_chip_id),
          (unsigned)sample.bme_status,
          (int)sample.bme_temp,
          (unsigned long)sample.bme_press_pa,
          (unsigned)sample.bme_rh);
}

static void lcd_timer_cb(app_timer_t *timer, void *data)
{
  (void)timer;
  (void)data;

  if (lcd_ok && cfg.display) {
    draw_lcd();
  }
}

static void handle(const da_message *m)
{
  da_config candidate;

  if (m->type == DA_GET_CONFIG && m->length == 0u) {
    send_config(m->sequence);
  } else if (m->type == DA_PING && m->length == 0u) {
    send_message(DA_PONG, m->sequence, NULL, 0u);
  } else if (m->type == DA_SET_CONFIG) {
    if (!da_config_unpack(&candidate, m->payload, m->length)) {
      nack(m->sequence, DA_ERROR_RANGE);
      return;
    }
    if (have_set && m->sequence == last_set_seq
        && memcmp(last_set, m->payload, DA_CONFIG_SIZE) == 0) {
      send_config(m->sequence);
      return;
    }
    if (!ready || apply_adv_interval(candidate.adv_ms, true) != SL_STATUS_OK) {
      nack(m->sequence, DA_ERROR_HARDWARE);
      return;
    }
    if (candidate.filter != cfg.filter) {
      aht_was_valid = false;
      bme_was_valid = false;
    }
    cfg = candidate;
    memcpy(last_set, m->payload, DA_CONFIG_SIZE);
    last_set_seq = m->sequence;
    have_set = true;

    (void)app_timer_stop(&sample_timer);
    app_assert_status(app_timer_start(&sample_timer,
                                      cfg.sample_ms,
                                      sample_timer_cb,
                                      NULL,
                                      true));
    send_config(m->sequence);
    if (lcd_ok) {
      if (cfg.display) {
        draw_lcd();
      } else {
        GLIB_clear(&glibContext);
        DMD_updateDisplay();
      }
    }
  } else {
    nack(m->sequence, DA_ERROR_COMMAND);
  }
}

/***************************************************************************//**
 * Application Init (Lab 3 memlcd_app_init + Lab 2/3 sensors init).
 ******************************************************************************/
SL_WEAK void app_init(void)
{
  sample.device_id = SYSTEM_GetUnique();
  sample.aht_status = DA_SENSOR_DISABLED;
  sample.bme_status = DA_SENSOR_DISABLED;
  sample.bme_chip_id = DA_CHIP_ID_NONE;

  /* Enable Memory LCD first so MemLCD CS (PC03) initializes cleanly before SPI sensor */
  if (sl_board_enable_display() == SL_STATUS_OK
      && DMD_init(0) == DMD_OK
      && GLIB_contextInit(&glibContext) == GLIB_OK) {
    glibContext.backgroundColor = White;
    glibContext.foregroundColor = Black;
    GLIB_setFont(&glibContext, (GLIB_Font_t *)&GLIB_FontNarrow6x8);
    GLIB_clear(&glibContext);
    lcd_ok = true;
  }

  sensors_init();

  if (lcd_ok) {
    draw_lcd();
  }

  app_log("DoAn2026 Cau 1 init (AHT20 I2C0 + GY-BME/BMP280 SPI USART2) completed\r\n");
}

/***************************************************************************//**
 * Application Process Action (Non-blocking UART COBS frame receiver).
 ******************************************************************************/
SL_WEAK void app_process_action(void)
{
  uint8_t input[48];
  size_t got = 0u;
  da_message m;

  (void)sl_iostream_read(sl_iostream_vcom_handle, input, sizeof(input), &got);
  for (size_t i = 0u; i < got; i++) {
    if (da_parser_push(&parser, input[i], &m)) {
      handle(&m);
    }
  }
}

/***************************************************************************//**
 * Bluetooth stack event handler (Lab 5 ADV style).
 ******************************************************************************/
void sl_bt_on_event(sl_bt_msg_t *evt)
{
  sl_status_t sc;
  bd_addr address;
  uint8_t address_type;
  size_t received = 0u;
  uint8_t random[4];

  switch (SL_BT_MSG_ID(evt->header)) {
    // -------------------------------
    // This event indicates the device has started and the radio is ready.
    case sl_bt_evt_system_boot_id:
      sc = sl_bt_system_get_identity_address(&address, &address_type);
      app_assert_status(sc);
      app_log("Bluetooth address: %02X:%02X:%02X:%02X:%02X:%02X (type %u)\r\n",
              address.addr[5], address.addr[4], address.addr[3],
              address.addr[2], address.addr[1], address.addr[0],
              (unsigned)address_type);

#if defined(SL_CATALOG_GATT_CONFIGURATION_PRESENT)
      {
        uint8_t system_id[8];
        system_id[0] = address.addr[5];
        system_id[1] = address.addr[4];
        system_id[2] = address.addr[3];
        system_id[3] = 0xFFu;
        system_id[4] = 0xFEu;
        system_id[5] = address.addr[2];
        system_id[6] = address.addr[1];
        system_id[7] = address.addr[0];
        sc = sl_bt_gatt_server_write_attribute_value(gattdb_system_id,
                                                     0,
                                                     sizeof(system_id),
                                                     system_id);
        app_assert_status(sc);
        sc = sl_bt_gatt_server_write_attribute_value(gattdb_device_name,
                                                     0,
                                                     sizeof(DA_BLE_DEVICE_NAME) - 1u,
                                                     (const uint8_t *)DA_BLE_DEVICE_NAME);
        app_assert_status(sc);
      }
#endif

      session_ok = (sl_bt_system_get_random_data(4, sizeof(random), &received, random) == SL_STATUS_OK)
                   && (received == 4u);
      if (session_ok) {
        sample.session = da_get_u32(random);
      }

      // Create an advertising set.
      sc = sl_bt_advertiser_create_set(&advertising_set_handle);
      app_assert_status(sc);

      // Set advertising interval.
      sc = apply_adv_interval(cfg.adv_ms, false);
      app_assert_status(sc);

      // Setting channel
      sc = sl_bt_advertiser_set_channel_map(advertising_set_handle, 7);
      app_assert_status(sc);

      // Add data to Adv packet
      fill_adv_packet(&sData, FLAG, COMPANY_ID, &sample, DA_BLE_DEVICE_NAME);
      app_log("fill_adv_packet completed\r\n");

      // Start advertise
      start_adv(&sData, advertising_set_handle);
      adv_ok = true;
      ready = true;
      app_log("Started advertising\r\n");

      sc = app_timer_start(&sample_timer, cfg.sample_ms, sample_timer_cb, NULL, true);
      app_assert_status(sc);

      sc = app_timer_start(&lcd_timer, 500u, lcd_timer_cb, NULL, true);
      app_assert_status(sc);
      break;

    // -------------------------------
    // This event indicates that a new connection was opened.
    case sl_bt_evt_connection_opened_id:
      app_log("Connection opened\r\n");
      break;

    // -------------------------------
    // This event indicates that a connection was closed.
    case sl_bt_evt_connection_closed_id:
      start_adv(&sData, advertising_set_handle);
      adv_ok = true;
      app_log("Connection closed, restarted advertising\r\n");
      break;

    default:
      break;
  }
}
