/***************************************************************************//**
 * @file app.c
 * @brief Node 2 (DHT11 on EXP_6 / PC01) BLE Beacon application for Cau 2 IPS.
 ******************************************************************************/
#include "sl_component_catalog.h"
#include "em_common.h"
#include "app_assert.h"
#include "app_log.h"
#include "app_timer.h"
#include "sl_bluetooth.h"
#if defined(SL_CATALOG_GATT_CONFIGURATION_PRESENT)
#include "gatt_db.h"
#endif
#include "app.h"
#include "beacon_lcd.h"
#include "beacon_protocol.h"
#include "board_config.h"
#include "custom_adv.h"
#include "dht11.h"
#include <stdio.h>
#include <string.h>

CustomAdv_t sData;

static app_timer_t update_timer;
static app_timer_t lcd_timer;
static uint8_t advertising_set_handle = 0xffu;

static da_c2_beacon_payload beacon = {
  .node_id = DA_BEACON_NODE_ID,
  .sensor_type = DA_C2_SENSOR_TYPE_DHT11,
  .sht_status = DA_C2_SENSOR_PENDING,
  .flags = 0u,
  .sht_temp = 0,
  .sht_rh_i16 = 0,
  .sht_rh = 0u,
  .extra_x100 = 0,
  .rssi_1m = (int8_t)DA_BEACON_RSSI_1M,
  .pos_x_dm = DA_NODE_POS_X_DM,
  .pos_y_dm = DA_NODE_POS_Y_DM,
  .seq = 0u
};

static bool adv_started = false;

static void draw_lcd_screen(void)
{
  char buf[32];

  if (!beacon_lcd_ready()) {
    return;
  }

  beacon_lcd_clear();
  beacon_lcd_line(0u, "CAU 2 - NODE 2");
  snprintf(buf, sizeof(buf), "Name: %s", DA_NODE_ADV_NAME);
  beacon_lcd_line(1u, buf);
  snprintf(buf, sizeof(buf), "Pos: (%u.%u, %u.%u)m",
           beacon.pos_x_dm / 10u, beacon.pos_x_dm % 10u,
           beacon.pos_y_dm / 10u, beacon.pos_y_dm % 10u);
  beacon_lcd_line(2u, buf);
  beacon_lcd_line(3u, "Sensor: DHT11 EXP6");
  snprintf(buf, sizeof(buf), "Temp: %d.%02u C", beacon.sht_temp / 100,
           (unsigned)(beacon.sht_temp < 0 ? -beacon.sht_temp : beacon.sht_temp) % 100u);
  beacon_lcd_line(4u, buf);
  snprintf(buf, sizeof(buf), "RH  : %u.%02u %%", beacon.sht_rh / 100u, beacon.sht_rh % 100u);
  beacon_lcd_line(5u, buf);
  snprintf(buf, sizeof(buf), "Status: %u", (unsigned)beacon.sht_status);
  beacon_lcd_line(6u, buf);
  snprintf(buf, sizeof(buf), "BLE: %s Seq:%u", adv_started ? "ON" : "ERR", (unsigned)beacon.seq);
  beacon_lcd_line(7u, buf);
  beacon_lcd_commit();
}

static void update_timer_cb(app_timer_t *timer, void *data)
{
  (void)timer;
  (void)data;

  beacon.sht_status = dht11_read(&beacon.sht_temp, &beacon.sht_rh);
  beacon.sht_rh_i16 = (int16_t)beacon.sht_rh;
  beacon.seq++;

  update_adv_data(&sData, advertising_set_handle, &beacon);
  app_log("Node2 DHT11 seq=%u status=%u T=%d.%02u C RH=%u.%02u%%\r\n",
          (unsigned)beacon.seq,
          (unsigned)beacon.sht_status,
          beacon.sht_temp / 100,
          (unsigned)(beacon.sht_temp < 0 ? -beacon.sht_temp : beacon.sht_temp) % 100u,
          beacon.sht_rh / 100u,
          beacon.sht_rh % 100u);
}

static void lcd_timer_cb(app_timer_t *timer, void *data)
{
  (void)timer;
  (void)data;
  draw_lcd_screen();
}

SL_WEAK void app_init(void)
{
  bool ok = dht11_init();
  beacon_lcd_init();
  draw_lcd_screen();
  app_log("Node 2 (DHT11 EXP_6/PC01) init: %s\r\n", ok ? "OK" : "FAILED");
}

SL_WEAK void app_process_action(void)
{
}

void sl_bt_on_event(sl_bt_msg_t *evt)
{
  sl_status_t sc;
  bd_addr address;
  uint8_t address_type;
  uint32_t units;

  switch (SL_BT_MSG_ID(evt->header)) {
    case sl_bt_evt_system_boot_id:
      sc = sl_bt_system_get_identity_address(&address, &address_type);
      app_assert_status(sc);
      app_log("Node 2 BT Addr: %02X:%02X:%02X:%02X:%02X:%02X\r\n",
              address.addr[5], address.addr[4], address.addr[3],
              address.addr[2], address.addr[1], address.addr[0]);

#if defined(SL_CATALOG_GATT_CONFIGURATION_PRESENT)
      {
        uint8_t system_id[8] = {
          address.addr[5], address.addr[4], address.addr[3], 0xFFu,
          0xFEu, address.addr[2], address.addr[1], address.addr[0]
        };
        sc = sl_bt_gatt_server_write_attribute_value(gattdb_system_id, 0, sizeof(system_id), system_id);
        app_assert_status(sc);
        sc = sl_bt_gatt_server_write_attribute_value(gattdb_device_name, 0,
                                                     strlen(DA_NODE_ADV_NAME),
                                                     (const uint8_t *)DA_NODE_ADV_NAME);
        app_assert_status(sc);
      }
#endif

      sc = sl_bt_advertiser_create_set(&advertising_set_handle);
      app_assert_status(sc);

      units = (DA_ADV_INTERVAL_MS * 8u) / 5u;
      sc = sl_bt_advertiser_set_timing(advertising_set_handle, (units * 4u) / 5u, units, 0, 0);
      app_assert_status(sc);

      sc = sl_bt_advertiser_set_channel_map(advertising_set_handle, 7);
      app_assert_status(sc);

      fill_adv_packet(&sData, FLAG, COMPANY_ID, &beacon, DA_NODE_ADV_NAME);
      start_adv(&sData, advertising_set_handle);
      adv_started = true;
      draw_lcd_screen();
      app_log("Started advertising %s\r\n", DA_NODE_ADV_NAME);

      sc = app_timer_start(&update_timer, DA_SAMPLE_INTERVAL_MS, update_timer_cb, NULL, true);
      app_assert_status(sc);

      sc = app_timer_start(&lcd_timer, 500u, lcd_timer_cb, NULL, true);
      app_assert_status(sc);
      break;

    case sl_bt_evt_connection_opened_id:
      app_log("Connection opened\r\n");
      break;

    case sl_bt_evt_connection_closed_id:
      start_adv(&sData, advertising_set_handle);
      app_log("Connection closed, restarted advertising\r\n");
      break;

    default:
      break;
  }
}
