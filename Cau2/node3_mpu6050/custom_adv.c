#include <string.h>
#include "sl_component_catalog.h"
#include "custom_adv.h"

void fill_adv_packet(CustomAdv_t *pData,
                     uint8_t flags,
                     uint16_t companyID,
                     const da_c2_beacon_payload *payload,
                     const char *name)
{
  size_t n;

  pData->len_flags = 0x02u;
  pData->type_flags = 0x01u;
  pData->val_flags = flags;

  pData->len_manuf = (uint8_t)(1u + 2u + DA_C2_MFG_PAYLOAD_SIZE);
  pData->type_manuf = 0xFFu;
  pData->company_LO = (uint8_t)(companyID & 0xFFu);
  pData->company_HI = (uint8_t)((companyID >> 8) & 0xFFu);

  if (payload != NULL) {
    da_c2_mfg_payload_pack(payload, pData->payload);
  } else {
    memset(pData->payload, 0, sizeof(pData->payload));
  }

  n = (name != NULL) ? strlen(name) : 0u;
  if (n > NAME_MAX_LENGTH) {
    pData->type_name = 0x08u; // Incomplete Local Name
    n = NAME_MAX_LENGTH;
  } else {
    pData->type_name = 0x09u; // Complete Local Name
  }

  memset(pData->name, 0, sizeof(pData->name));
  if (n > 0u) {
    memcpy(pData->name, name, n);
  }
  pData->dummy = '\0';
  pData->len_name = (uint8_t)(1u + n);

  pData->data_size = (uint8_t)(3u + (1u + pData->len_manuf) + (1u + pData->len_name));
}

void start_adv(CustomAdv_t *pData, uint8_t advertising_set_handle)
{
  sl_status_t sc;
#if defined(SL_CATALOG_BLUETOOTH_FEATURE_CONNECTION_PRESENT)
  uint8_t mode = sl_bt_legacy_advertiser_connectable;
#else
  uint8_t mode = sl_bt_legacy_advertiser_scannable;
#endif

  sc = sl_bt_legacy_advertiser_set_data(advertising_set_handle,
                                        0,
                                        pData->data_size,
                                        (const uint8_t *)pData);
  app_assert(sc == SL_STATUS_OK,
             "[E: 0x%04x] Failed to set advertising data\n",
             (int)sc);

  sc = sl_bt_legacy_advertiser_start(advertising_set_handle, mode);
  app_assert(sc == SL_STATUS_OK,
             "[E: 0x%04x] Failed to start advertising\n",
             (int)sc);
}

void update_adv_data(CustomAdv_t *pData,
                     uint8_t advertising_set_handle,
                     const da_c2_beacon_payload *payload)
{
  sl_status_t sc;

  if (payload != NULL) {
    da_c2_mfg_payload_pack(payload, pData->payload);
  }

  sc = sl_bt_legacy_advertiser_set_data(advertising_set_handle,
                                        0,
                                        pData->data_size,
                                        (const uint8_t *)pData);
  /* Do not halt MCU on transient controller busy states during 10 Hz payload refreshes. */
  (void)sc;
}
