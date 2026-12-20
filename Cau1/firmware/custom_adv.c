/***************************************************************************//**
 * @file custom_adv.c
 * @brief Custom BLE Advertising packet builder (Lab 5 ADV sample style).
 *        Packs AHT20 (I2C) + GY-BME/BMP280 (SPI) readings into 31-byte ADV.
 ******************************************************************************/
#include <string.h>
#include "sl_component_catalog.h"
#include "custom_adv.h"

static uint8_t to_bcd(uint32_t v)
{
  if (v > 99u) {
    v = 99u;
  }
  return (uint8_t)(((v / 10u) << 4u) | (v % 10u));
}

static void encode_temp_bcd(int16_t temp_x100, bool valid, uint8_t out[2])
{
  bool neg;
  uint32_t abs_v;
  uint32_t whole;

  if (!valid) {
    out[0] = 0u;
    out[1] = 0u;
    return;
  }

  neg = (temp_x100 < 0);
  abs_v = neg ? (uint32_t)(-temp_x100) : (uint32_t)temp_x100;
  whole = abs_v / 100u;
  if (neg && whole > 79u) {
    whole = 79u;
  } else if (whole > 99u) {
    whole = 99u;
  }
  out[0] = (uint8_t)(to_bcd(whole) | (neg ? 0x80u : 0u));
  out[1] = to_bcd(abs_v % 100u);
}

static void encode_u16_x100_bcd(uint16_t val_x100, bool valid, uint8_t out[2])
{
  uint32_t whole;
  uint32_t frac;

  if (!valid) {
    out[0] = 0u;
    out[1] = 0u;
    return;
  }

  whole = val_x100 / 100u;
  frac = val_x100 % 100u;
  if (whole > 99u) {
    whole = 99u;
    frac = 99u;
  }
  out[0] = to_bcd(whole);
  out[1] = to_bcd(frac);
}

static void encode_press_hpa_bcd(uint32_t press_pa, bool valid, uint8_t out[3])
{
  uint32_t hpa_int;
  uint32_t hpa_frac;

  if (!valid) {
    out[0] = 0u;
    out[1] = 0u;
    out[2] = 0u;
    return;
  }

  hpa_int = press_pa / 100u;
  hpa_frac = press_pa % 100u;
  if (hpa_int > 9999u) {
    hpa_int = 9999u;
    hpa_frac = 99u;
  }
  out[0] = to_bcd(hpa_int / 100u);
  out[1] = to_bcd(hpa_int % 100u);
  out[2] = to_bcd(hpa_frac);
}

/* Pack 9-byte BCD payload for Simplicity Connect (only Sensor 1 + Sensor 2):
 *   [0..1] AHT20 Temp BCD   (e.g. 27 97 = 27.97 C, bit7 negative sign)
 *   [2..3] AHT20 RH   BCD   (e.g. 43 80 = 43.80 %)
 *   [4..5] BMP/BME Temp BCD (e.g. 28 57 = 28.57 C, bit7 negative sign)
 *   [6..8] Pressure hPa BCD (e.g. 10 12 26 = 1012.26 hPa) */
static void populate_manuf_payload(CustomAdv_t *pData, const da_sample *sample)
{
  uint8_t *p = pData->payload;
  bool aht_ok;
  bool bme_ok;

  memset(p, 0, DA_ADV_PAYLOAD_SIZE);
  if (sample == NULL) {
    return;
  }

  aht_ok = (sample->aht_status == DA_SENSOR_OK);
  bme_ok = (sample->bme_status == DA_SENSOR_OK);

  encode_temp_bcd(sample->aht_temp, aht_ok, p + 0);
  encode_u16_x100_bcd(sample->aht_rh, aht_ok, p + 2);
  encode_temp_bcd(sample->bme_temp, bme_ok, p + 4);
  encode_press_hpa_bcd(sample->bme_press_pa, bme_ok, p + 6);
}

void fill_adv_packet(CustomAdv_t *pData,
                     uint8_t flags,
                     uint16_t companyID,
                     const da_sample *sample,
                     const char *name)
{
  size_t n;

  pData->len_flags = 0x02u;
  pData->type_flags = 0x01u;
  pData->val_flags = flags;

  // 1 (type) + 2 (company ID) + 16 (sensor payload) = 19 bytes
  pData->len_manuf = (uint8_t)(1u + 2u + DA_ADV_PAYLOAD_SIZE);
  pData->type_manuf = 0xFFu;
  pData->company_LO = (uint8_t)(companyID & 0xFFu);
  pData->company_HI = (uint8_t)((companyID >> 8u) & 0xFFu);

  populate_manuf_payload(pData, sample);

  n = (name != NULL) ? strlen(name) : 0u;
  memset(pData->name, 0, sizeof(pData->name));
  memset(pData->scan_rsp, 0, sizeof(pData->scan_rsp));
  pData->dummy = '\0';
  pData->scan_rsp_size = 0u;

  if (n == 0u) {
    pData->len_name = 0u;
    pData->type_name = 0u;
    // Total ADV bytes = Flags (3) + Manuf (20) = 23 bytes
    pData->data_size = (uint8_t)(3u + (1u + pData->len_manuf));
  } else if (n <= NAME_MAX_LENGTH) {
    pData->type_name = 0x09u; // Complete Local Name in ADV packet (Lab 5 style)
    memcpy(pData->name, name, n);
    pData->len_name = (uint8_t)(1u + n);
    // Calculate total length of advertising data (max 31 bytes)
    pData->data_size = (uint8_t)(3u + (1u + pData->len_manuf) + (1u + pData->len_name));
  } else {
    // Primary ADV holds Flags + 16B Sensor Data (23B <= 31B).
    // Place full name in Scan Response (max 29 chars + 2B header = 31B) so it is not truncated.
    uint8_t rsp_type = 0x09u; // Complete Local Name
    if (n > SCAN_RSP_NAME_MAX) {
      rsp_type = 0x08u; // Shortened Local Name
      n = SCAN_RSP_NAME_MAX;
    }
    pData->len_name = 0u;
    pData->type_name = 0u;
    pData->data_size = (uint8_t)(3u + (1u + pData->len_manuf));
    pData->scan_rsp[0] = (uint8_t)(1u + n);
    pData->scan_rsp[1] = rsp_type;
    memcpy(&pData->scan_rsp[2], name, n);
    pData->scan_rsp_size = (uint8_t)(2u + n);
  }
}

void start_adv(CustomAdv_t *pData, uint8_t advertising_set_handle)
{
  sl_status_t sc;
#if defined(SL_CATALOG_BLUETOOTH_FEATURE_CONNECTION_PRESENT)
  uint8_t mode = sl_bt_legacy_advertiser_connectable;
#else
  uint8_t mode = sl_bt_legacy_advertiser_scannable;
#endif

  // Set custom advertising payload
  sc = sl_bt_legacy_advertiser_set_data(advertising_set_handle,
                                        sl_bt_advertiser_advertising_data_packet,
                                        pData->data_size,
                                        (const uint8_t *)pData);
  app_assert(sc == SL_STATUS_OK,
             "[E: 0x%04x] Failed to set advertising data\n",
             (int)sc);

  // Set Scan Response packet when full name exceeds primary ADV capacity
  if (pData->scan_rsp_size > 0u) {
    sc = sl_bt_legacy_advertiser_set_data(advertising_set_handle,
                                          sl_bt_advertiser_scan_response_packet,
                                          pData->scan_rsp_size,
                                          pData->scan_rsp);
    app_assert(sc == SL_STATUS_OK,
               "[E: 0x%04x] Failed to set scan response data\n",
               (int)sc);
  }

  // Start advertising using custom data
  sc = sl_bt_legacy_advertiser_start(advertising_set_handle, mode);
  app_assert(sc == SL_STATUS_OK,
             "[E: 0x%04x] Failed to start advertising\n",
             (int)sc);
}

void update_adv_data(CustomAdv_t *pData,
                     uint8_t advertising_set_handle,
                     const da_sample *sample)
{
  sl_status_t sc;

  // Update the variable fields in the custom advertising packet
  populate_manuf_payload(pData, sample);

  // Set custom advertising payload (ignore transient busy status)
  sc = sl_bt_legacy_advertiser_set_data(advertising_set_handle,
                                        sl_bt_advertiser_advertising_data_packet,
                                        pData->data_size,
                                        (const uint8_t *)pData);
  (void)sc;
}
