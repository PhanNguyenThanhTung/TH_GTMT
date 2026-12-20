#ifndef _CUSTOM_ADV_H_
#define _CUSTOM_ADV_H_

#ifdef __cplusplus
extern "C" {
#endif

#include <stdint.h>
#include "sl_bt_api.h"
#include "app_assert.h"
#include "protocol.h"

#define NAME_MAX_LENGTH     6u
#define SCAN_RSP_NAME_MAX   29u
#define FLAG                0x06u
#define COMPANY_ID          0x02FFu
#define DA_ADV_VERSION      6u
#define DA_ADV_PAYLOAD_SIZE 9u

typedef struct {
  // 3 bytes for Flag type
  uint8_t len_flags;
  uint8_t type_flags;
  uint8_t val_flags;

  // Manufacturer Specific Data (0xFF, Silicon Labs Company ID 0x02FF)
  uint8_t len_manuf;
  uint8_t type_manuf;
  // First two bytes must contain the manufacturer ID (little-endian order)
  uint8_t company_LO;
  uint8_t company_HI;

  // 9-byte BCD telemetry payload: Sensor 1 (AHT20: T, RH) + Sensor 2 (BMP/BME280: T, P)
  uint8_t payload[DA_ADV_PAYLOAD_SIZE];

  // Length of the name AD element is variable, adding it last to keep things simple
  uint8_t len_name;
  uint8_t type_name;

  // Total AD size = 3 + 20 + 2 + 6 = 31 bytes (max legacy BLE ADV packet)
  char name[NAME_MAX_LENGTH];

  // These values are NOT included in the actual advertising payload, just for bookkeeping
  char dummy;
  uint8_t data_size;
  uint8_t scan_rsp[31];
  uint8_t scan_rsp_size;
} CustomAdv_t;

void fill_adv_packet(CustomAdv_t *pData,
                     uint8_t flags,
                     uint16_t companyID,
                     const da_sample *sample,
                     const char *name);
void start_adv(CustomAdv_t *pData, uint8_t advertising_set_handle);
void update_adv_data(CustomAdv_t *pData,
                     uint8_t advertising_set_handle,
                     const da_sample *sample);

#ifdef __cplusplus
}
#endif

#endif /* _CUSTOM_ADV_H_ */
