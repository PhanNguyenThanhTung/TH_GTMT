#ifndef _CUSTOM_ADV_H_
#define _CUSTOM_ADV_H_

#ifdef __cplusplus
extern "C" {
#endif

#include <stdint.h>
#include "sl_bt_api.h"
#include "app_assert.h"
#include "beacon_protocol.h"

#define NAME_MAX_LENGTH 10

#define FLAG            0x06u
#define COMPANY_ID      0x02FFu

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

  // 12-byte Cau 2 payload (Node ID, Sensor type/status, values, RSSI@1m, X, Y, seq)
  uint8_t payload[DA_C2_MFG_PAYLOAD_SIZE];

  // Length of the name AD element is variable, adding it last to keep things simple
  uint8_t len_name;
  uint8_t type_name;

  // Total AD payload <= 31 bytes (3 + 16 + 2 + 10 = 31)
  char name[NAME_MAX_LENGTH];

  // Bookkeeping only (NOT included in actual advertising payload)
  char dummy;
  uint8_t data_size;
} CustomAdv_t;

void fill_adv_packet(CustomAdv_t *pData,
                     uint8_t flags,
                     uint16_t companyID,
                     const da_c2_beacon_payload *payload,
                     const char *name);
void start_adv(CustomAdv_t *pData, uint8_t advertising_set_handle);
void update_adv_data(CustomAdv_t *pData,
                     uint8_t advertising_set_handle,
                     const da_c2_beacon_payload *payload);

#ifdef __cplusplus
}
#endif

#endif /* _CUSTOM_ADV_H_ */
